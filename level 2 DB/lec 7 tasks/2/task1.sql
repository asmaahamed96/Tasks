SELECT e.first_name, e.last_name, d.department_name
FROM employees e
LEFT OUTER JOIN departments d
ON e.department_id = d.department_id;


SELECT p.product_name, c.category_name
FROM products p
LEFT OUTER JOIN categories c
ON p.category_id = c.category_id;


SELECT s.student_name, c.course_name
FROM students s
LEFT OUTER JOIN enrollments en
ON s.student_id = en.student_id
LEFT OUTER JOIN courses c
ON en.course_id = c.course_id;


SELECT o.order_id, o.order_date, c.customer_name
FROM orders o
LEFT OUTER JOIN customers c
ON o.customer_id = c.customer_id;


SELECT d.department_name,
       e.first_name || ' ' || e.last_name AS manager_name
FROM departments d
LEFT OUTER JOIN employees e
ON d.manager_id = e.employee_id;


SELECT b.book_title, a.author_name
FROM books b
LEFT OUTER JOIN authors a
ON b.author_id = a.author_id;


SELECT i.invoice_id, i.invoice_date, p.payment_status
FROM invoices i
LEFT OUTER JOIN payments p
ON i.invoice_id = p.invoice_id;


SELECT e.first_name, e.last_name, p.project_name
FROM employees e
LEFT OUTER JOIN projects_assigned pa
ON e.employee_id = pa.employee_id
LEFT OUTER JOIN projects p
ON pa.project_id = p.project_id;