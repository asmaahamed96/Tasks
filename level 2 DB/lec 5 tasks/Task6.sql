CREATE TABLE Language(id NUMBER PRIMARY KEY,
					name varchar(255)NOT NULL);


CREATE TABLE Teacher(id NUMBER PRIMARY KEY,
					name varchar(255)NOT NULL,
					salary NUMBER,
					language_id NUMBER NOT NULL,
 					CONSTRAINT languageFk FOREIGN KEY(language_id) REFERENCES
					LANGUAGE(id));