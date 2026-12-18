package divelog

import (
	"context"
	"database/sql"
	"errors"
	"strings"
	"time"

	"github.com/google/uuid"
)

// GroupMembers lists, for each of the diver's entries, the other people's entries in its group.
func (r *Repository) GroupMembers(ctx context.Context, userID uuid.UUID) (map[uuid.UUID][]GroupMember, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT mine.id, other.id, other.user_id, COALESCE(u.display_name, ''), u.avatar_url
		FROM dive_log_entries mine
		JOIN dive_log_entries other ON other.group_id = mine.group_id AND other.user_id <> mine.user_id
		JOIN users u ON u.id = other.user_id AND u.deleted_at IS NULL
		WHERE mine.user_id = $1 AND mine.group_id IS NOT NULL
		ORDER BY other.created_at
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	out := map[uuid.UUID][]GroupMember{}
	for rows.Next() {
		var mine uuid.UUID
		var m GroupMember
		if err := rows.Scan(&mine, &m.EntryID, &m.UserID, &m.Name, &m.AvatarURL); err != nil {
			return nil, err
		}
		out[mine] = append(out[mine], m)
	}
	return out, rows.Err()
}

// groupUserIDs lists everyone else with an entry in the group.
func (r *Repository) groupUserIDs(ctx context.Context, groupID, exceptUserID uuid.UUID) ([]uuid.UUID, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT DISTINCT user_id FROM dive_log_entries WHERE group_id = $1 AND user_id <> $2
	`, groupID, exceptUserID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var ids []uuid.UUID
	for rows.Next() {
		var id uuid.UUID
		if err := rows.Scan(&id); err != nil {
			return nil, err
		}
		ids = append(ids, id)
	}
	return ids, rows.Err()
}

func (r *Repository) userExists(ctx context.Context, id uuid.UUID) (bool, error) {
	var ok bool
	err := r.DB.QueryRowContext(ctx, `SELECT EXISTS(SELECT 1 FROM users WHERE id = $1 AND deleted_at IS NULL)`, id).Scan(&ok)
	return ok, err
}

// linkBuddies makes two divers accepted buddies of each other.
func (r *Repository) linkBuddies(ctx context.Context, a, b uuid.UUID) error {
	_, err := r.DB.ExecContext(ctx, `
		INSERT INTO dive_buddies (user_id, buddy_id, accepted) VALUES ($1, $2, true), ($2, $1, true)
		ON CONFLICT (user_id, buddy_id) DO UPDATE SET accepted = true
	`, a, b)
	return err
}

// dropProposalsInGroup removes suggestions the diver no longer needs: they are in the dive now.
func (r *Repository) dropProposalsInGroup(ctx context.Context, userID, groupID uuid.UUID) error {
	_, err := r.DB.ExecContext(ctx, `
		DELETE FROM dive_proposals p USING dive_log_entries e
		WHERE p.entry_id = e.id AND e.group_id = $2 AND p.to_user_id = $1
	`, userID, groupID)
	return err
}

// addProposal returns false when this person already has the suggestion.
func (r *Repository) addProposal(ctx context.Context, entryID, toUserID uuid.UUID) (bool, error) {
	res, err := r.DB.ExecContext(ctx, `
		INSERT INTO dive_proposals (entry_id, to_user_id) VALUES ($1, $2) ON CONFLICT DO NOTHING
	`, entryID, toUserID)
	if err != nil {
		return false, err
	}
	n, err := res.RowsAffected()
	return n > 0, err
}

// blocked reports whether either diver blocked the other.
func (r *Repository) blocked(ctx context.Context, a, b uuid.UUID) (bool, error) {
	var ok bool
	err := r.DB.QueryRowContext(ctx, `
		SELECT EXISTS(SELECT 1 FROM user_blocks WHERE (blocker_user_id = $1 AND blocked_user_id = $2)
			OR (blocker_user_id = $2 AND blocked_user_id = $1))
	`, a, b).Scan(&ok)
	return ok, err
}

// isBuddy reports whether buddyID is in userID's accepted list.
func (r *Repository) isBuddy(ctx context.Context, userID, buddyID uuid.UUID) (bool, error) {
	var ok bool
	err := r.DB.QueryRowContext(ctx, `
		SELECT EXISTS(SELECT 1 FROM dive_buddies WHERE user_id = $1 AND buddy_id = $2 AND accepted)
	`, userID, buddyID).Scan(&ok)
	return ok, err
}

// Proposal is a dive a buddy suggested for this diver's log.
type Proposal struct {
	ID        uuid.UUID
	Entry     Entry
	CreatedAt time.Time
}

func (r *Repository) ListProposals(ctx context.Context, userID uuid.UUID) ([]Proposal, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT p.id, p.created_at, `+prefixed("e", entryColumns)+`
		FROM dive_proposals p JOIN dive_log_entries e ON e.id = p.entry_id
		WHERE p.to_user_id = $1
		ORDER BY p.created_at DESC
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []Proposal
	for rows.Next() {
		var p Proposal
		var id uuid.UUID
		var at time.Time
		if err := scanEntry(prefixedRow{rows, []any{&id, &at}}, &p.Entry); err != nil {
			return nil, err
		}
		p.ID, p.CreatedAt = id, at
		out = append(out, p)
	}
	return out, rows.Err()
}

func (r *Repository) DeleteProposal(ctx context.Context, id, toUserID uuid.UUID) error {
	res, err := r.DB.ExecContext(ctx, `DELETE FROM dive_proposals WHERE id = $1 AND to_user_id = $2`, id, toUserID)
	if err != nil {
		return err
	}
	if n, _ := res.RowsAffected(); n == 0 {
		return ErrNotFound
	}
	return nil
}

// SharedEntries lists the buddy's entries that share a group with one of the diver's, each with the diver's own entry id.
func (r *Repository) SharedEntries(ctx context.Context, userID, buddyID uuid.UUID) ([]SharedEntry, error) {
	// A buddy who opened their log to buddies shows every dive; otherwise only the shared ones.
	rows, err := r.DB.QueryContext(ctx, `
		SELECT (SELECT mine.id FROM dive_log_entries mine WHERE mine.user_id = $1 AND mine.group_id = theirs.group_id LIMIT 1),
			`+prefixed("theirs", entryColumns)+`
		FROM dive_log_entries theirs
		WHERE theirs.user_id = $2 AND (
			EXISTS (SELECT 1 FROM dive_log_entries mine WHERE mine.user_id = $1 AND mine.group_id = theirs.group_id)
			OR (
				EXISTS (SELECT 1 FROM users WHERE id = $2 AND log_visibility = 'buddies')
				AND EXISTS (SELECT 1 FROM dive_buddies WHERE user_id = $2 AND buddy_id = $1 AND accepted)
			)
		)
		ORDER BY theirs.dived_at DESC
	`, userID, buddyID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []SharedEntry
	for rows.Next() {
		var s SharedEntry
		if err := scanEntry(prefixedRow{rows, []any{&s.MyEntryID}}, &s.Entry); err != nil {
			return nil, err
		}
		out = append(out, s)
	}
	return out, rows.Err()
}

// SharedEntry is a buddy's entry seen from a dive the diver shares with them.
type SharedEntry struct {
	MyEntryID uuid.NullUUID // invalid for a dive from their open log they weren't on
	Entry     Entry
}

// prefixedRow scans some leading columns before handing the rest to scanEntry.
type prefixedRow struct {
	row  interface{ Scan(...any) error }
	head []any
}

func (p prefixedRow) Scan(dest ...any) error { return p.row.Scan(append(p.head, dest...)...) }

func prefixed(alias, columns string) string {
	parts := strings.Split(columns, ",")
	for i, c := range parts {
		parts[i] = alias + "." + strings.TrimSpace(c)
	}
	return strings.Join(parts, ", ")
}

// BuddyListItem is one accepted buddy with how often the two dived together.
type BuddyListItem struct {
	UserID             uuid.UUID
	Name               string
	AvatarURL          *string
	CertificationLevel *string
	DiveCount          int
	SharedDives        int
	LastSharedAt       *time.Time
}

// BuddyRequest is someone who asked to be in the diver's list.
type BuddyRequest struct {
	UserID    uuid.UUID
	Name      string
	AvatarURL *string
	CreatedAt time.Time
}

func (r *Repository) ListBuddies(ctx context.Context, userID uuid.UUID) ([]BuddyListItem, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT u.id, COALESCE(u.display_name, ''), u.avatar_url, u.certification_level,
			u.dive_count + (SELECT count(*) FROM dive_log_entries WHERE user_id = u.id),
			count(theirs.id), max(theirs.dived_at)
		FROM dive_buddies b
		JOIN users u ON u.id = b.buddy_id AND u.deleted_at IS NULL
		LEFT JOIN dive_log_entries mine ON mine.user_id = b.user_id AND mine.group_id IS NOT NULL
		LEFT JOIN dive_log_entries theirs ON theirs.group_id = mine.group_id AND theirs.user_id = b.buddy_id
		WHERE b.user_id = $1 AND b.accepted
		GROUP BY u.id
		ORDER BY max(theirs.dived_at) DESC NULLS LAST, u.display_name
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	out := []BuddyListItem{}
	for rows.Next() {
		var b BuddyListItem
		var last sql.NullTime
		if err := rows.Scan(&b.UserID, &b.Name, &b.AvatarURL, &b.CertificationLevel, &b.DiveCount, &b.SharedDives, &last); err != nil {
			return nil, err
		}
		if last.Valid {
			b.LastSharedAt = &last.Time
		}
		out = append(out, b)
	}
	return out, rows.Err()
}

func (r *Repository) ListBuddyRequests(ctx context.Context, userID uuid.UUID) ([]BuddyRequest, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT u.id, COALESCE(u.display_name, ''), u.avatar_url, b.created_at
		FROM dive_buddies b
		JOIN users u ON u.id = b.user_id AND u.deleted_at IS NULL
		WHERE b.buddy_id = $1 AND NOT b.accepted
		ORDER BY b.created_at DESC
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	out := []BuddyRequest{}
	for rows.Next() {
		var b BuddyRequest
		if err := rows.Scan(&b.UserID, &b.Name, &b.AvatarURL, &b.CreatedAt); err != nil {
			return nil, err
		}
		out = append(out, b)
	}
	return out, rows.Err()
}

// requestBuddy asks to add buddyID; when they already asked first, both become buddies. Returns whether they are buddies now.
func (r *Repository) requestBuddy(ctx context.Context, userID, buddyID uuid.UUID) (bool, error) {
	var theyAsked bool
	err := r.DB.QueryRowContext(ctx, `SELECT accepted FROM dive_buddies WHERE user_id = $2 AND buddy_id = $1`, userID, buddyID).Scan(&theyAsked)
	if err != nil && !errors.Is(err, sql.ErrNoRows) {
		return false, err
	}
	if err == nil {
		return true, r.linkBuddies(ctx, userID, buddyID)
	}
	_, err = r.DB.ExecContext(ctx, `
		INSERT INTO dive_buddies (user_id, buddy_id) VALUES ($1, $2) ON CONFLICT DO NOTHING
	`, userID, buddyID)
	return false, err
}

// acceptBuddy confirms a pending request from buddyID; ErrNotFound when there is none.
func (r *Repository) acceptBuddy(ctx context.Context, userID, buddyID uuid.UUID) error {
	var exists bool
	if err := r.DB.QueryRowContext(ctx, `SELECT EXISTS(SELECT 1 FROM dive_buddies WHERE user_id = $2 AND buddy_id = $1)`, userID, buddyID).Scan(&exists); err != nil {
		return err
	}
	if !exists {
		return ErrNotFound
	}
	return r.linkBuddies(ctx, userID, buddyID)
}

// removeBuddy declines a request, cancels one, or ends a buddy link, in both directions.
func (r *Repository) removeBuddy(ctx context.Context, userID, buddyID uuid.UUID) error {
	_, err := r.DB.ExecContext(ctx, `
		DELETE FROM dive_buddies WHERE (user_id = $1 AND buddy_id = $2) OR (user_id = $2 AND buddy_id = $1)
	`, userID, buddyID)
	return err
}

func (r *Repository) setGroup(ctx context.Context, id, groupID uuid.UUID) error {
	_, err := r.DB.ExecContext(ctx, `UPDATE dive_log_entries SET group_id = $2 WHERE id = $1`, id, groupID)
	return err
}

// dropProposalsExcept withdraws suggestions for people no longer tagged on the entry.
func (r *Repository) dropProposalsExcept(ctx context.Context, entryID uuid.UUID, keep []uuid.UUID) error {
	if keep == nil {
		keep = []uuid.UUID{}
	}
	_, err := r.DB.ExecContext(ctx, `
		DELETE FROM dive_proposals WHERE entry_id = $1 AND NOT (to_user_id = ANY($2))
	`, entryID, keep)
	return err
}

// UserName is the diver's display name, empty when unknown.
func (r *Repository) UserName(ctx context.Context, id uuid.UUID) (string, error) {
	var name string
	err := r.DB.QueryRowContext(ctx, `SELECT COALESCE(display_name, '') FROM users WHERE id = $1`, id).Scan(&name)
	if errors.Is(err, sql.ErrNoRows) {
		return "", nil
	}
	return name, err
}

// LinkName is the name pages opened from a link show: the diver's chosen one, or their first name.
func (r *Repository) LinkName(ctx context.Context, id uuid.UUID) (string, error) {
	var name string
	err := r.DB.QueryRowContext(ctx, `
		SELECT COALESCE(NULLIF(btrim(link_name), ''), split_part(btrim(COALESCE(display_name, '')), ' ', 1))
		FROM users WHERE id = $1
	`, id).Scan(&name)
	if errors.Is(err, sql.ErrNoRows) {
		return "", nil
	}
	return name, err
}
