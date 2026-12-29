SELECT c.customer_id, c.customer_name, o.order_id, o.order_date
FROM customers c
FULL OUTER JOIN orders o
ON c.customer_id = o.customer_id;


SELECT e.first_name, e.last_name, p.project_name
FROM employees e
FULL OUTER JOIN projects_assigned pa
ON e.employee_id = pa.employee_id
FULL OUTER JOIN projects p
ON pa.project_id = p.project_id;


SELECT p.product_name, s.supplier_name
FROM products p
FULL OUTER JOIN suppliers s
ON p.supplier_id = s.supplier_id;


SELECT s.student_name, c.course_name
FROM students s
FULL OUTER JOIN enrollments en
ON s.student_id = en.student_id
FULL OUTER JOIN courses c
ON en.course_id = c.course_id;


SELECT a.author_name, b.book_title
FROM authors a
FULL OUTER JOIN books b
ON a.author_id = b.author_id;


SELECT e.first_name, e.last_name, d.department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;


SELECT t.transaction_id, t.amount, pm.method_name
FROM transactions t
FULL OUTER JOIN payment_methods pm
ON t.payment_method_id = pm.payment_method_id;


SELECT COALESCE(c1.customer_id, c2.customer_id) AS customer_id,
       c1.customer_name AS region1_customer_name,
       c2.customer_name AS region2_customer_name
FROM customers_region1 c1
FULL OUTER JOIN customers_region2 c2
ON c1.customer_id = c2.customer_id;