CREATE TABLE t (id int NOT NULL, v text, w text) PARTITION BY RANGE (id);
CREATE INDEX t_v_idx ON t (v);
CREATE INDEX t_w_idx ON t (w);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
CREATE TABLE t_2 PARTITION OF t FOR VALUES FROM (100) TO (200);
-- Attached with an index of its own, which becomes its copy of t_v_idx.
CREATE TABLE t_3 (id int NOT NULL, v text, w text);
CREATE INDEX t_3_by_v ON t_3 (v);
ALTER TABLE t ATTACH PARTITION t_3 FOR VALUES FROM (200) TO (300);
