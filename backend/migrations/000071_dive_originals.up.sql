-- What a dive was read from (a computer's bytes or an imported file), kept so it can be read again later.
CREATE TABLE dive_originals (
    id          uuid PRIMARY KEY,
    user_id     uuid NOT NULL REFERENCES users(id),
    kind        text NOT NULL CHECK (kind IN ('computer', 'file')),
    format      text NOT NULL,
    model       integer,
    object_key  text NOT NULL,
    size_bytes  integer NOT NULL,
    sha256      text NOT NULL,
    created_at  timestamptz NOT NULL DEFAULT now(),
    UNIQUE (user_id, sha256)
);

ALTER TABLE dive_log_entries ADD COLUMN original_id uuid REFERENCES dive_originals(id) ON DELETE SET NULL;
CREATE INDEX dive_log_entries_original_id_idx ON dive_log_entries (original_id) WHERE original_id IS NOT NULL;
