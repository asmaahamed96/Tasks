CREATE TABLE Employee(id NUMBER PRIMARY KEY,
					name varchar(255) NOT NULL,
					age number);

CREATE TABLE Phone(id NUMBER PRIMARY KEY,
					phoneNumber VARCHAR2(20),
					employee_id NUMBER NOT NULL UNIQUE,
					CONSTRAINT employeeFK FOREIGN KEY(employee_id) REFERENCES Employee(id) );