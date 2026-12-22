package divelog

import (
	"context"
	"crypto/sha256"
	"database/sql"
	"encoding/hex"
	"errors"
	"log"

	"github.com/google/uuid"
)

// Vault stores originals privately; upload.Vault fits it.
type Vault interface {
	Put(key, contentType string, data []byte) error
	Remove(key string) error
}

const (
	OriginalComputer = "computer"
	OriginalFile     = "file"
)

// ComputerFormats are the computers whose bytes the app can parse again.
var ComputerFormats = map[string]bool{"shearwater": true}

// MaxComputerOriginalSize is far above one dive's bytes, which run to tens of KB.
const MaxComputerOriginalSize = 1 << 20

// keepOriginal stores data once per diver, however many times it is sent.
func (s *Service) keepOriginal(ctx context.Context, userID uuid.UUID, kind, format string, model *int, data []byte) (uuid.UUID, error) {
	sum := sha256.Sum256(data)
	hash := hex.EncodeToString(sum[:])
	if id, err := s.Repo.OriginalByHash(ctx, userID, hash); err == nil || !errors.Is(err, sql.ErrNoRows) {
		return id, err
	}
	id := uuid.New()
	key := "originals/" + userID.String() + "/" + id.String()
	if err := s.Originals.Put(key, "application/octet-stream", data); err != nil {
		return uuid.Nil, err
	}
	err := s.Repo.CreateOriginal(ctx, id, userID, kind, format, model, key, len(data), hash)
	if uniqueViolation(err) {
		// The same bytes arrived twice at once.
		_ = s.Originals.Remove(key)
		return s.Repo.OriginalByHash(ctx, userID, hash)
	}
	if err != nil {
		_ = s.Originals.Remove(key)
		return uuid.Nil, err
	}
	return id, nil
}

// dropUnused removes originals no dive points to any more.
func (s *Service) dropUnused(ctx context.Context, ids ...uuid.UUID) {
	if s.Originals == nil || len(ids) == 0 {
		return
	}
	keys, err := s.Repo.DeleteUnusedOriginals(ctx, ids)
	if err != nil {
		log.Printf("divelog: could not drop originals: %v", err)
		return
	}
	for _, key := range keys {
		if err := s.Originals.Remove(key); err != nil {
			log.Printf("divelog: could not remove original %s: %v", key, err)
		}
	}
}

// SetComputerOriginal keeps the bytes a computer gave for this dive, replacing what was kept before.
func (s *Service) SetComputerOriginal(ctx context.Context, id, callerUserID uuid.UUID, format string, model int, data []byte) error {
	e, err := s.ownEntry(ctx, id, callerUserID)
	if err != nil {
		return err
	}
	if e.ComputerDiveID == nil || !ComputerFormats[format] || len(data) == 0 || len(data) > MaxComputerOriginalSize {
		return ErrInvalidArgument
	}
	if s.Originals == nil {
		return nil
	}
	original, err := s.keepOriginal(ctx, e.UserID, OriginalComputer, format, &model, data)
	if err != nil {
		return err
	}
	previous, err := s.Repo.LinkOriginal(ctx, id, original, false)
	if err != nil {
		return err
	}
	if previous.Valid && previous.UUID != original {
		s.dropUnused(ctx, previous.UUID)
	}
	return nil
}
