SELECT first_name, last_name
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


SELECT customer_id, customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(*) = (
        SELECT MAX(COUNT(*))
        FROM orders
        GROUP BY customer_id
    )
);


SELECT product_id, product_name, price
FROM products
WHERE price > ANY (
    SELECT p.price
    FROM products p
    JOIN categories c
    ON p.category_id = c.category_id
    WHERE c.category_name = 'Accessories'
);


SELECT first_name, last_name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    WHERE first_name = 'John'
    AND last_name = 'Smith'
);


SELECT *
FROM orders
WHERE customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE city = 'New York'
);


SELECT department_id, department_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);


SELECT student_id, student_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments en
    WHERE en.student_id = s.student_id
);


SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);


SELECT product_id, product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM products p
    JOIN categories cat
    ON p.category_id = cat.category_id
    WHERE cat.category_name = 'A'
    AND NOT EXISTS (
        SELECT 1
        FROM orders o
        JOIN order_details od
        ON o.order_id = od.order_id
        WHERE o.customer_id = c.customer_id
        AND od.product_id = p.product_id
    )
);