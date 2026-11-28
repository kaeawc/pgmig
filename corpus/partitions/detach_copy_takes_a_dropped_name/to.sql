CREATE TABLE t (id int NOT NULL, v text, CONSTRAINT t_id_key UNIQUE (id)) PARTITION BY RANGE (id);
CREATE INDEX t_v_idx ON t (v);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
-- Detached: its copies are renamed to the names u gives up, after u's index and key are dropped.
CREATE TABLE t_2 (id int NOT NULL, v text, CONSTRAINT t_2_unique_id UNIQUE (id));
CREATE INDEX t_2_by_v ON t_2 (v);
CREATE TABLE u (id int, v text);
