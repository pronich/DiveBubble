-- Which dive on which computer this is ("shearwater:<serial>:<id>"), so it is never loaded twice; NULL when not read from a computer.
ALTER TABLE dive_log_entries ADD COLUMN computer_dive_id TEXT;
