SELECT e.first_name, e.last_name, d.department_name
FROM employees e
RIGHT OUTER JOIN departments d
ON e.department_id = d.department_id;


SELECT o.order_id, o.order_date, c.customer_name
FROM orders o
RIGHT OUTER JOIN customers c
ON o.customer_id = c.customer_id;


SELECT s.student_name, c.course_name
FROM students s
RIGHT OUTER JOIN enrollments en
ON s.student_id = en.student_id
RIGHT OUTER JOIN courses c
ON en.course_id = c.course_id;


SELECT e.first_name, e.last_name, p.project_name
FROM employees e
RIGHT OUTER JOIN projects_assigned pa
ON e.employee_id = pa.employee_id
RIGHT OUTER JOIN projects p
ON pa.project_id = p.project_id;


SELECT pm.method_name, t.transaction_id, t.amount
FROM transactions t
RIGHT OUTER JOIN payment_methods pm
ON t.payment_method_id = pm.payment_method_id;


SELECT b.book_title, a.author_name
FROM books b
RIGHT OUTER JOIN authors a
ON b.author_id = a.author_id;


SELECT p.product_name, c.category_name
FROM products p
RIGHT OUTER JOIN categories c
ON p.category_id = c.category_id;


SELECT s.student_name, d.room_number
FROM students s
RIGHT OUTER JOIN dorm_rooms d
ON s.room_id = d.room_id;