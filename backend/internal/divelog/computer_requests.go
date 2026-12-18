package divelog

import (
	"context"
	"errors"
	"strings"

	"github.com/google/uuid"
)

var ErrInvalidComputerModel = errors.New("invalid computer model")

// RequestComputer records a diver's computer that can't be loaded over Bluetooth yet; userID is uuid.Nil for a guest.
func (s *Service) RequestComputer(ctx context.Context, userID uuid.UUID, model string) error {
	model = strings.TrimSpace(model)
	if model == "" || len([]rune(model)) > 100 {
		return ErrInvalidComputerModel
	}
	var user uuid.NullUUID
	if userID != uuid.Nil {
		user = uuid.NullUUID{UUID: userID, Valid: true}
	}
	_, err := s.Repo.DB.ExecContext(ctx, `INSERT INTO computer_requests (model, user_id) VALUES ($1, $2)`, model, user)
	return err
}
