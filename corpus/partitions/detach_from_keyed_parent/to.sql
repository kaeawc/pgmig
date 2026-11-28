CREATE TABLE t (id int NOT NULL, code text NOT NULL, PRIMARY KEY (id), UNIQUE (code, id)) PARTITION BY RANGE (id);
CREATE TABLE t_1 PARTITION OF t FOR VALUES FROM (1) TO (100);
-- Detached: its copy of the primary key keeps the name Postgres gave it, its copy of the unique
-- constraint is renamed.
CREATE TABLE t_2 (id int NOT NULL, code text NOT NULL, CONSTRAINT t_2_pkey PRIMARY KEY (id), CONSTRAINT t_2_code_unique UNIQUE (code, id));
-- Detached without a primary key: its copy is dropped.
CREATE TABLE t_3 (id int NOT NULL, code text NOT NULL, UNIQUE (code, id));
