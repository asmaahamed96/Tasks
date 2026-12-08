CREATE TABLE Player(id NUMBER NOT NULL UNIQUE,
					name varchar(255) UNIQUE,
					age NUMBER);

CREATE TABLE Manager(id NUMBER NOT NULL,
					name varchar(255),
					salary NUMBER,
					CONSTRAINT ManagerUK1 UNIQUE(id,name));


DROP TABLE MANAGER;

CREATE TABLE Manager(id NUMBER PRIMARY KEY,
					name varchar(255),
					age NUMBER);