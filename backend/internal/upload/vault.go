package upload

import (
	"bytes"
	"context"
	"errors"
	"os"
	"path/filepath"

	"github.com/aws/aws-sdk-go-v2/aws"
	"github.com/aws/aws-sdk-go-v2/service/s3"
	"github.com/aws/aws-sdk-go-v2/service/s3/types"
)

// Vault keeps private files under a key: never public, unlike photos.
type Vault interface {
	Put(key, contentType string, data []byte) error
	Remove(key string) error
}

func (b *SpacesBackend) Put(key, contentType string, data []byte) error {
	_, err := b.client.PutObject(context.Background(), &s3.PutObjectInput{
		Bucket:      aws.String(b.bucket),
		Key:         aws.String(key),
		Body:        bytes.NewReader(data),
		ContentType: aws.String(contentType),
		ACL:         types.ObjectCannedACLPrivate,
	})
	return err
}

func (b *SpacesBackend) Remove(key string) error {
	_, err := b.client.DeleteObject(context.Background(), &s3.DeleteObjectInput{Bucket: aws.String(b.bucket), Key: aws.String(key)})
	return err
}

// LocalVault is the dev stand-in for Spaces; its folder is never served.
type LocalVault struct {
	Dir string
}

func (v LocalVault) Put(key, _ string, data []byte) error {
	path := filepath.Join(v.Dir, filepath.FromSlash(key))
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		return err
	}
	return os.WriteFile(path, data, 0o600)
}

func (v LocalVault) Remove(key string) error {
	err := os.Remove(filepath.Join(v.Dir, filepath.FromSlash(key)))
	if errors.Is(err, os.ErrNotExist) {
		return nil
	}
	return err
}
