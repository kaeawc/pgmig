CREATE TABLE t (id int NOT NULL, v text, CONSTRAINT t_id_key UNIQUE (id)) PARTITION BY RANGE (id);
CREATE INDEX t_v_idx ON t (v);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
CREATE TABLE t_2 PARTITION OF t FOR VALUES FROM (100) TO (200);
-- Another table holds the names the detached partition's copies are to take (index names are
-- unique per schema).
CREATE TABLE u (id int, v text, CONSTRAINT t_2_unique_id UNIQUE (id));
CREATE INDEX t_2_by_v ON u (v);
