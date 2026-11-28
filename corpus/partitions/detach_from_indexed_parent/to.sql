CREATE TABLE t (id int NOT NULL, v text, w text) PARTITION BY RANGE (id);
CREATE INDEX t_v_idx ON t (v);
CREATE INDEX t_w_idx ON t (w);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
-- Detached: keeps its copy of t_v_idx under the name Postgres gave it, and renames its copy of
-- t_w_idx.
CREATE TABLE t_2 (id int NOT NULL, v text, w text);
CREATE INDEX t_2_v_idx ON t_2 (v);
CREATE INDEX t_2_by_w ON t_2 (w);
-- Detached: keeps the index it was attached with, and drops its copy of t_w_idx.
CREATE TABLE t_3 (id int NOT NULL, v text, w text);
CREATE INDEX t_3_by_v ON t_3 (v);
