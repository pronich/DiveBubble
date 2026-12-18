-- gases: array of {o2, he} in percent, in order of use; NULL means the source did not say.
ALTER TABLE dive_log_entries ADD COLUMN gases JSONB;
-- Offset of the dive site's clock from UTC, so a dive keeps its own local time wherever the phone is later; NULL on older rows.
ALTER TABLE dive_log_entries ADD COLUMN utc_offset_minutes INTEGER;
