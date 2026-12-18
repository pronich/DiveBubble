DROP TABLE dive_proposals;
DROP TABLE dive_buddies;
ALTER TABLE dive_log_entries DROP COLUMN shared_by_user_id;
DROP INDEX dive_log_entries_group_id_idx;
ALTER TABLE dive_log_entries DROP COLUMN group_id;
