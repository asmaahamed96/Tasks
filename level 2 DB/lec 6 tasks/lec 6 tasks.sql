--✅ 1. CHECK Constraint (Code Samples)

CREATE TABLE employees_copy(id NUMBER,first_name varchar2(50),age NUMBER,
CONSTRAINT age_check CHECK (age>18 OR age=18));

CREATE TABLE staff (id NUMBER,first_name varchar2(50),salary NUMBER,
CONSTRAINT salary_check CHECK (salary>= 3000 AND SALARY<= 10000));

ALTER TABLE products ADD CONSTRAINT check_price CHECK(price>0);

CREATE TABLE Students_copy(id NUMBER,first_name varchar2(50),age NUMBER,grade varchar2(50),
CONSTRAINT grade_check_1 CHECK (grade IN ('A','B','C','D','E','F' )));
-------------------------------------------------------------------------------------------------------
--🛠️ 2. Adding Constraints via ALTER TABLE (Code Samples)

ALTER TABLE CUSTOMERS MODIFY email CONSTRAINT email_nn NOT NULL;

ALTER TABLE Users ADD CONSTRAINT user_name_uk UNIQUE (username);

ALTER TABLE ORDERS ADD CONSTRAINT customer_FK FOREIGN KEY (customer_id) REFERENCES Customers(id);

ALTER TABLE ACCOUNTS ADD CONSTRAINT balance_G_T_0 CHECK (balance >= 0);

ALTER TABLE DEPARTMENTS ADD CONSTRAINT id_P_K PRIMARY KEY (department_id);
----------------------------------------------------------------------------------------------------------
--❌ 3. Dropping (Removing) Constraints (Code Samples)

ALTER TABLE EMPLOYEES DROP CONSTRAINT EMP_SALARY_MIN;

ALTER TABLE USERS DROP CONSTRAINT UK_USERS_EMAIL;

ALTER TABLE PRODUCTS DROP CONSTRAINT PK_PRODUCTS;

ALTER TABLE orders DROP CONSTRAINT CUSTOMER_FK;

ALTER TABLE CONTACTS DROP CONSTRAINT SYS_C007751;

---------------------------------------------------------------------------------------------------------
--✏️ 4. Renaming Constraints (Code Samples)

ALTER TABLE students RENAME constraint chk_age to check_min_age;

ALTER TABLE employees RENAME CONSTRAINT EMP_DEPT_FK to fk_employee_department;

ALTER TABLE USERS RENAME CONSTRAINT PK_USERS TO pk_users_id;

ALTER TABLE users RENAME CONSTRAINT USER_NAME_UK TO uk_user_name;

-- SQL Server
EXEC sp_rename 'dbo.chk_age', 'check_min_age', 'OBJECT';

-- PostgreSQL
ALTER TABLE Students
RENAME CONSTRAINT chk_age TO check_min_age;
-------------------------------------------------------------------------------------------------------------

--🚫 5. Disabling Constraints (Code Samples)

ALTER TABLE orders disable CONSTRAINT fk_customer_order;

ALTER TABLE Products disable CONSTRAINT NN_PRODUCTS_NAME;

ALTER TABLE Products disable CONSTRAINT PK_PRODUCTS;

ALTER TABLE Products disable CONSTRAINT UK_PRODUCTS_NAME;

ALTER TABLE ACCOUNTS disable CONSTRAINT BALANCE_G_T_0;

ALTER TABLE DEPARTMENTS disable CONSTRAINT DEPT_ID_PK;

ALTER TABLE table_name DISABLE CONSTRAINT constraint_name;
--Repeat this statement for each constraint on the table before bulk inserting data.

-----------------------------------------------------------------------------------------------------------------
--✅ 6. Enabling Constraints (Code Samples)
ALTER TABLE ORDERS enable CONSTRAINT fk_customer_order;

ALTER TABLE Products enable CONSTRAINT NN_PRODUCTS_NAME;

ALTER TABLE Products enable CONSTRAINT PK_PRODUCTS;

ALTER TABLE Products enable CONSTRAINT UK_PRODUCTS_NAME;

ALTER TABLE staff enable CONSTRAINT SALARY_CHECK;

ALTER TABLE DEPARTMENTS enable CONSTRAINT DEPT_ID_PK;

SELECT constraint_name, status
FROM user_constraints
WHERE table_name = 'TABLE_NAME'
AND constraint_name = 'CONSTRAINT_NAME'
AND status = 'DISABLED';

-- If the constraint is disabled, execute:

ALTER TABLE table_name
ENABLE CONSTRAINT constraint_name;
------------------------------------------------------------------------------------------------------------------





