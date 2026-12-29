SELECT first_name, last_name, department_name
FROM employees
JOIN departments USING (department_id);


SELECT order_id, order_date, customer_name
FROM orders
JOIN customers USING (id);


SELECT product_name, supplier_name
FROM products
JOIN suppliers USING (id);


SELECT student_name, course_title
FROM students
JOIN enrollments USING (student_id)
JOIN courses USING (id);


SELECT invoice_number, product_name
FROM invoices
JOIN products USING (id);


SELECT project_name, first_name, last_name
FROM projects
JOIN emp_projects USING (project_id)
JOIN employees USING (id);


SELECT author_name, book_title
FROM authors
JOIN books USING (author_id);


SELECT sales_orders.*, first_name, last_name
FROM sales_orders
JOIN employees USING (id);


SELECT schedule_id, course_id, class_date, class_time, instructor_name
FROM course_schedules
JOIN instructors USING (id);


SELECT transaction_id, transaction_date, amount, account_holder_name
FROM transactions
JOIN accounts USING (id);