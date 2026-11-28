CREATE TABLE t (id int NOT NULL, v text DEFAULT 'any', w text) PARTITION BY RANGE (id);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
-- Partitions created with a default and NOT NULL of their own, then planned as created without
-- them and altered.
CREATE TABLE t_2 PARTITION OF t (v DEFAULT 'two', w NOT NULL) FOR VALUES FROM (100) TO (200);
CREATE TABLE t_3 PARTITION OF t (v DEFAULT NULL) FOR VALUES FROM (200) TO (300);
