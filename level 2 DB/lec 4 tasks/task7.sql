--1. Character Functions – Part 3 (TRIM, LTRIM, RTRIM)


CREATE TABLE customers (full_name varchar2(50));

INSERT INTO customers (full_name) VALUES ('      Ahmed Ali       ');
INSERT INTO customers (full_name) VALUES ('     Mona Hassan      ');
INSERT INTO customers (full_name) VALUES ('     Sara Mohamed     ');

SELECT TRIM(both' ' FROM full_name )trm FROM customers;

SELECT LTRIM(full_name )trm FROM customers;

SELECT RTRIM(full_name )trm FROM customers;

INSERT INTO customers (full_name) VALUES ('*****Mohamed******');

SELECT TRIM(both'*' FROM full_name )trm FROM customers;

------------------------------------------------------------------------

--2. Character Functions – Part 4 (REPLACE, LPAD, RPAD)


SELECT REPLACE('promotion','o' ,'0') rpl FROM dual;

SELECT REPLACE('This is a basic course','basic','advanced') rpl FROM dual;

CREATE TABLE department (dept_name varchar2(50) );

INSERT INTO department (dept_name) VALUES ('Human Resources');
INSERT INTO department (dept_name) VALUES ('IT');
INSERT INTO department (dept_name) VALUES ('Finance');

SELECT LPAD(dept_name,15,'*')PAD FROM department;

SELECT RPAD(dept_name,15,'-')PAD FROM department;


---------------------------------------------------------------------------
--3. TO_CHAR Function



SELECT TO_CHAR(SYSDATE,'DD-MON-YYYY') "current date" FROM dual;

SELECT TO_CHAR(SYSDATE,'Day, Month YYYY') "current date" FROM dual;

SELECT TO_CHAR(999999.99,'999,999.99') "formatted string " FROM dual;

SELECT TO_CHAR(SALARY,'9999999999$') "currency symbol" FROM EMPLOYEES;

SELECT TO_CHAR(SYSDATE,'YYYY/MM/DD HH24:MI:SS') "current date" FROM dual;


---------------------------------------------------------------------------
--4. Oracle Conditional Expressions – CASE Expressions


CREATE TABLE students (name varchar2(50), score NUMBER);

INSERT INTO students (name, score) VALUES ('Ahmed', 95);
INSERT INTO students (name, score) VALUES ('Mona', 85);
INSERT INTO students (name, score) VALUES ('Ali', 75);
INSERT INTO students (name, score) VALUES ('Sara', 65);
INSERT INTO students (name, score) VALUES ('Omar', 50);

SELECT name, score, 
CASE 
WHEN score>=90  THEN 'A'
WHEN score>=80  THEN 'B'
WHEN score>=70  THEN 'C'
ELSE 'F'
END "assign grades"
FROM students;




SELECT name, score, 
CASE 
WHEN score>=60  THEN 'Pass'
ELSE 'Fail'
END "assign pass or fail"
FROM students;



SELECT name, score, 
CASE 
WHEN score>=90  THEN 'Excellent'
WHEN score>=80  THEN 'Good'
WHEN score>=70  THEN 'Average'
ELSE 'Needs Improvement'
END "message for each student"
FROM students;


SELECT TO_CHAR(SYSDATE,'Day'),
CASE trim(TO_CHAR(SYSDATE,'Day'))
	WHEN 'Saturday' THEN 'Today is Saturday'
	WHEN 'Sunday' THEN 'Today is Sunday'
	WHEN 'Monday' THEN 'Today is Monday'
	WHEN 'Tuesday' THEN 'Today is Tuesday'
	WHEN 'Wednesday' THEN 'Today is Wednesday'
	WHEN 'Thursday' THEN 'Today is Thursday'
	WHEN 'Friday' THEN 'Today is Friday'
END "formatted date"
FROM dual;


-----------------------------------------------------------------------
--5. Oracle Conditional Expressions – DECODE Function



SELECT DECODE(score,100,'A',90,'B',80,'C',70,'F') RESULT FROM STUDENTS;


CREATE TABLE status_log (status_code varchar2(50));

INSERT INTO status_log (status_code) VALUES ('N');
INSERT INTO status_log (status_code) VALUES ('I');
INSERT INTO status_log (status_code) VALUES ('C');

SELECT  status_code, DECODE(status_code,'N','New','I','In Progress','C','Completed')AS full_status_code FROM status_log;

CREATE TABLE PRODUCT (product_name varchar2(50),quantity number);
INSERT INTO PRODUCT (product_name,quantity) VALUES ('Laptop',2);
INSERT INTO PRODUCT (product_name,quantity) VALUES ('Mouse',1);
INSERT INTO PRODUCT (product_name,quantity) VALUES ('Keyboard',0);

SELECT quantity , DECODE(quantity ,0,'Out of Stock','Available')AS status FROM PRODUCT;


SELECT DEPARTMENT_NAME , DECODE(DEPARTMENT_NAME,'Human Resources',500,'IT',1000,'Sales',1500,300)AS bonus FROM DEPARTMENTS;































