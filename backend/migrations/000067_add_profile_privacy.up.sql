-- Who sees the profile: buddies only, or anyone with its link (also in a browser).
ALTER TABLE users ADD COLUMN profile_visibility TEXT NOT NULL DEFAULT 'buddies' CHECK (profile_visibility IN ('buddies', 'link'));
-- Who sees the whole log: only the diver, or their buddies too; shared dives are always visible to those in them.
ALTER TABLE users ADD COLUMN log_visibility TEXT NOT NULL DEFAULT 'private' CHECK (log_visibility IN ('private', 'buddies'));
-- The name shown on links and web pages; NULL means the first word of display_name.
ALTER TABLE users ADD COLUMN link_name TEXT;
