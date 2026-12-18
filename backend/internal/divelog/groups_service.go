package divelog

import (
	"context"

	"slices"

	"github.com/google/uuid"
)

// afterSave links the diver with a group they just [joined] and suggests the dive to buddies tagged on it.
func (s *Service) afterSave(ctx context.Context, e Entry, joined bool) (Entry, error) {
	var inGroup []uuid.UUID
	if e.GroupID.Valid {
		others, err := s.Repo.groupUserIDs(ctx, e.GroupID.UUID, e.UserID)
		if err != nil {
			return Entry{}, err
		}
		inGroup = others
	}
	// Only on joining, and as a request the others confirm: a dive link can travel further than the dive.
	if joined && len(inGroup) > 0 {
		for _, other := range inGroup {
			if err := s.askToBeBuddies(ctx, e.UserID, other); err != nil {
				return Entry{}, err
			}
		}
		if err := s.Repo.dropProposalsInGroup(ctx, e.UserID, e.GroupID.UUID); err != nil {
			return Entry{}, err
		}
		s.changed(ctx, inGroup...)
	}

	var tagged []uuid.UUID
	for _, b := range e.Buddies {
		if b.UserID == nil || *b.UserID == e.UserID || slices.Contains(inGroup, *b.UserID) {
			continue
		}
		ok, err := s.Repo.isBuddy(ctx, e.UserID, *b.UserID)
		if err != nil {
			return Entry{}, err
		}
		if ok {
			tagged = append(tagged, *b.UserID)
		}
	}
	if err := s.Repo.dropProposalsExcept(ctx, e.ID, tagged); err != nil {
		return Entry{}, err
	}
	if len(tagged) == 0 {
		return e, nil
	}
	if !e.GroupID.Valid {
		e.GroupID = uuid.NullUUID{UUID: uuid.New(), Valid: true}
		if err := s.Repo.setGroup(ctx, e.ID, e.GroupID.UUID); err != nil {
			return Entry{}, err
		}
	}
	var proposed []uuid.UUID
	for _, to := range tagged {
		added, err := s.Repo.addProposal(ctx, e.ID, to)
		if err != nil {
			return Entry{}, err
		}
		if added {
			proposed = append(proposed, to)
		}
	}
	if len(proposed) > 0 && s.OnProposed != nil {
		s.OnProposed(ctx, e.UserID, e, proposed)
	}
	s.changed(ctx, proposed...)
	return e, nil
}

// askToBeBuddies sends a buddy request, or confirms one the other diver already sent.
func (s *Service) askToBeBuddies(ctx context.Context, from, to uuid.UUID) error {
	if blocked, err := s.Repo.blocked(ctx, from, to); err != nil || blocked {
		return err
	}
	already, err := s.Repo.isBuddy(ctx, from, to)
	if err != nil || already {
		return err
	}
	accepted, err := s.Repo.requestBuddy(ctx, from, to)
	if err == nil && !accepted && s.OnBuddyRequested != nil {
		s.OnBuddyRequested(ctx, from, to)
	}
	return err
}

// ListWithGroups returns the diver's entries with the other people in each one's group.
func (s *Service) ListWithGroups(ctx context.Context, userID uuid.UUID) ([]Entry, map[uuid.UUID][]GroupMember, error) {
	entries, err := s.Repo.ListByUser(ctx, userID)
	if err != nil {
		return nil, nil, err
	}
	members, err := s.Repo.GroupMembers(ctx, userID)
	return entries, members, err
}

// Shared returns a dive opened from its link; only dives someone shared by QR or link are visible.
func (s *Service) Shared(ctx context.Context, id uuid.UUID) (Entry, string, error) {
	e, err := s.Repo.GetByID(ctx, id)
	if err != nil {
		return Entry{}, "", err
	}
	if !e.GroupID.Valid {
		return Entry{}, "", ErrNotFound
	}
	name, err := s.Repo.LinkName(ctx, e.UserID)
	return e, name, err
}

func (s *Service) ListProposals(ctx context.Context, userID uuid.UUID) ([]Proposal, error) {
	return s.Repo.ListProposals(ctx, userID)
}

func (s *Service) DeclineProposal(ctx context.Context, id, userID uuid.UUID) error {
	return s.Repo.DeleteProposal(ctx, id, userID)
}

func (s *Service) ListBuddies(ctx context.Context, userID uuid.UUID) ([]BuddyListItem, []BuddyRequest, error) {
	buddies, err := s.Repo.ListBuddies(ctx, userID)
	if err != nil {
		return nil, nil, err
	}
	requests, err := s.Repo.ListBuddyRequests(ctx, userID)
	return buddies, requests, err
}

// RequestBuddy asks to add someone, or confirms when they asked first. Returns whether they are buddies now.
func (s *Service) RequestBuddy(ctx context.Context, userID, buddyID uuid.UUID) (bool, error) {
	if userID == buddyID {
		return false, ErrInvalidArgument
	}
	ok, err := s.Repo.userExists(ctx, buddyID)
	if err != nil {
		return false, err
	}
	if !ok {
		return false, ErrNotFound
	}
	// A blocked request looks sent, so the other side can't tell.
	if blocked, err := s.Repo.blocked(ctx, userID, buddyID); err != nil || blocked {
		return false, err
	}
	already, err := s.Repo.isBuddy(ctx, userID, buddyID)
	if err != nil || already {
		return already, err
	}
	accepted, err := s.Repo.requestBuddy(ctx, userID, buddyID)
	if err == nil && !accepted && s.OnBuddyRequested != nil {
		s.OnBuddyRequested(ctx, userID, buddyID)
	}
	if err == nil {
		s.changed(ctx, buddyID)
	}
	return accepted, err
}

func (s *Service) AcceptBuddy(ctx context.Context, userID, buddyID uuid.UUID) error {
	err := s.Repo.acceptBuddy(ctx, userID, buddyID)
	if err == nil {
		s.changed(ctx, buddyID)
	}
	return err
}

func (s *Service) RemoveBuddy(ctx context.Context, userID, buddyID uuid.UUID) error {
	err := s.Repo.removeBuddy(ctx, userID, buddyID)
	if err == nil {
		s.changed(ctx, buddyID)
	}
	return err
}

func (s *Service) changed(ctx context.Context, userIDs ...uuid.UUID) {
	if len(userIDs) > 0 && s.OnChanged != nil {
		s.OnChanged(ctx, userIDs...)
	}
}

func (s *Service) SharedEntries(ctx context.Context, userID, buddyID uuid.UUID) ([]SharedEntry, error) {
	return s.Repo.SharedEntries(ctx, userID, buddyID)
}
