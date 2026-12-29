SELECT first_name, last_name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 10
);


SELECT first_name, last_name, salary
FROM employees
WHERE salary < ALL (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);


SELECT product_id, product_name, price
FROM products
WHERE price IN (
    SELECT p.price
    FROM products p
    JOIN categories c
    ON p.category_id = c.category_id
    WHERE c.category_name = 'Electronics'
);


SELECT customer_id, customer_name
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN order_details od
    ON o.order_id = od.order_id
    JOIN products p
    ON od.product_id = p.product_id
    WHERE p.price > 1000
);


SELECT first_name, last_name, job_id
FROM employees
WHERE job_id IN (
    SELECT job_id
    FROM employees
    GROUP BY job_id
    HAVING COUNT(*) > 1
);


SELECT department_id, department_name
FROM departments
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(*) > 1
);


SELECT o.*
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.city IN (
    SELECT c2.city
    FROM customers c2
    JOIN orders o2
    ON c2.customer_id = o2.customer_id
    GROUP BY c2.city
    HAVING COUNT(DISTINCT c2.customer_id) > 1
);


SELECT book_id, book_title
FROM books
WHERE author_id IN (
    SELECT author_id
    FROM books
    GROUP BY author_id
    HAVING COUNT(*) > 1
);


SELECT student_id, student_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id IN (
        SELECT c.course_id
        FROM courses c
        JOIN instructors i
        ON c.instructor_id = i.instructor_id
        WHERE i.instructor_name = 'Dr. Smith'
    )
);


SELECT first_name, last_name, salary
FROM employees
WHERE salary IN (
    SELECT salary
    FROM employees
    WHERE department_id = 30
);