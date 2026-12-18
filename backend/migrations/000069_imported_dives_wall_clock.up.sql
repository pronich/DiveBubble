-- Files imported before migration 63 stored the dive's wall clock as UTC; offset 0 says so.
UPDATE dive_log_entries SET utc_offset_minutes = 0 WHERE source = 'imported' AND utc_offset_minutes IS NULL;
