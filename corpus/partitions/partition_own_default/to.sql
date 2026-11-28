CREATE TABLE t (id int NOT NULL, v text DEFAULT 'any', n int DEFAULT 0) PARTITION BY RANGE (id);
-- Takes its parent's new defaults.
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
-- Defaults of its own: another one for v, none for n. The parent's new defaults reach it first.
CREATE TABLE t_2 PARTITION OF t FOR VALUES FROM (100) TO (200);
ALTER TABLE t_2 ALTER COLUMN v SET DEFAULT 'two';
ALTER TABLE t_2 ALTER COLUMN n DROP DEFAULT;
-- Keeps its own default for v while its parent's changes.
CREATE TABLE t_3 PARTITION OF t FOR VALUES FROM (200) TO (300);
ALTER TABLE t_3 ALTER COLUMN v SET DEFAULT 'three';
-- A new partition with a default of its own.
CREATE TABLE t_4 PARTITION OF t FOR VALUES FROM (300) TO (400);
ALTER TABLE t_4 ALTER COLUMN v SET DEFAULT 'four';
