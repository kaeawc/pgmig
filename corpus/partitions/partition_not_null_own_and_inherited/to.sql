-- t drops NOT NULL. Postgres 15 to 17 drop it from every partition with it; Postgres 18 keeps
-- t_2's and t_3's, which are their own too.
CREATE TABLE t (id int NOT NULL, v text) PARTITION BY RANGE (id);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
CREATE TABLE t_2 PARTITION OF t FOR VALUES FROM (100) TO (200);
-- Keeps NOT NULL of its own.
CREATE TABLE t_3 PARTITION OF t FOR VALUES FROM (200) TO (300);
ALTER TABLE t_3 ALTER COLUMN v SET NOT NULL;
