-- Which version of the chart data a dive holds; NULL is everything stored before version 2 (CNS, GF99, ppO2, N2 load).
ALTER TABLE dive_log_entries ADD COLUMN chart_version smallint;
