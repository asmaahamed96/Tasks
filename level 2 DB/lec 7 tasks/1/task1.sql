SELECT first_name, last_name, department_name
FROM employees
NATURAL JOIN departments;

SELECT  order_date, TOTAL_AMOUNT,  FIRST_NAME
FROM orders
NATURAL JOIN customers;

SELECT student_name, course_name
FROM students
NATURAL JOIN enrollments
NATURAL JOIN courses;

SELECT project_name, first_name, last_name
FROM projects
NATURAL JOIN emp_projects
NATURAL JOIN employees;

SELECT invoice_id, product_id, product_name, quantity, unit_price
FROM invoice_details
NATURAL JOIN products;

SELECT book_name, author_name
FROM books
NATURAL JOIN authors;

SELECT schedule_id, class_date, class_time, instructor_name
FROM class_schedules
NATURAL JOIN instructors;

SELECT supplier_name, product_name
FROM suppliers
NATURAL JOIN supplier_products
NATURAL JOIN products;

SELECT customer_name, order_id, order_date,
       shipping_id, shipping_date, shipping_address
FROM customers
NATURAL JOIN orders
NATURAL JOIN shipping;

SELECT first_name, last_name, job_title
FROM employees
NATURAL JOIN jobs;