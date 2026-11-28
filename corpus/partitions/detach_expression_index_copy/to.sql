CREATE TABLE t (id int NOT NULL, v text) PARTITION BY RANGE (id);
CREATE INDEX t_lower_v_idx ON t (lower(v));
-- Detached: Postgres named its copy of the expression index after the expression (t_1_lower_idx),
-- which it renames.
CREATE TABLE t_1 (id int NOT NULL, v text);
CREATE INDEX t_1_by_lower_v ON t_1 (lower(v));
-- Detached without the index: its copy is dropped.
CREATE TABLE t_2 (id int NOT NULL, v text);
