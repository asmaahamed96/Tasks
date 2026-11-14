CREATE TABLE STUDENTS(name varchar2(50),marks NUMBER );

INSERT INTO STUDENTS (name, marks) VALUES ('Ahmed', 85);
INSERT INTO STUDENTS (name, marks) VALUES ('Mona', 92);
INSERT INTO STUDENTS (name, marks) VALUES ('Ali', 78);
INSERT INTO STUDENTS (name, marks) VALUES ('Sara', 95);
INSERT INTO STUDENTS (name, marks) VALUES ('Omar', 88);

SELECT name , marks, 
CASE 
WHEN marks >=90 THEN 'A' 
WHEN marks >=80  THEN 'B' 
WHEN marks >=70 THEN 'C'
ELSE 'F'
END "assign grades" 
FROM STUDENTS;



