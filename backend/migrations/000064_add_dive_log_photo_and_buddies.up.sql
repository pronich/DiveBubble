ALTER TABLE dive_log_entries ADD COLUMN photo_url TEXT;
-- buddies: array of {name}; NULL means nobody was added.
ALTER TABLE dive_log_entries ADD COLUMN buddies JSONB;
