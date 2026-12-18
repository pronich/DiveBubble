-- Dives with the same group_id were dived together; the app picks the id, so a QR works offline.
ALTER TABLE dive_log_entries ADD COLUMN group_id UUID;
CREATE INDEX dive_log_entries_group_id_idx ON dive_log_entries (group_id) WHERE group_id IS NOT NULL;
-- Who shared this dive, when it was taken from a buddy's QR or suggestion.
ALTER TABLE dive_log_entries ADD COLUMN shared_by_user_id UUID REFERENCES users(id) ON DELETE SET NULL;

-- One row per direction: user_id has buddy_id in their list once the row is accepted.
CREATE TABLE dive_buddies (
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    buddy_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    accepted BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, buddy_id),
    CHECK (user_id <> buddy_id)
);
CREATE INDEX dive_buddies_buddy_id_idx ON dive_buddies (buddy_id);

-- A buddy tagged someone from their list on a dive; that person decides whether to take it.
CREATE TABLE dive_proposals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    entry_id UUID NOT NULL REFERENCES dive_log_entries(id) ON DELETE CASCADE,
    to_user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (entry_id, to_user_id)
);
CREATE INDEX dive_proposals_to_user_id_idx ON dive_proposals (to_user_id);
