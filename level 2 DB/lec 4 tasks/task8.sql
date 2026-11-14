--1. AVG Function


SELECT AVG(salary)FROM EMPLOYEES;


-----------------------------------------------------------------------------------

--2. COUNT Function

SELECT count(*)FROM EMPLOYEES;


-----------------------------------------------------------------------------------

--3. MAX Function

SELECT max(salary)FROM EMPLOYEES;


-----------------------------------------------------------------------------------

--4. MIN Function

SELECT min(salary)FROM EMPLOYEES;

-----------------------------------------------------------------------------------

--5. SUM Function

SELECT sum(salary)FROM EMPLOYEES;


-----------------------------------------------------------------------------------

--6. GROUP BY Clause (Part 1)

SELECT department_id , AVG(salary) FROM EMPLOYEES GROUP BY department_id;

-----------------------------------------------------------------------------------

--7. GROUP BY Clause (Part 2)

SELECT job_id , COUNT(*) FROM EMPLOYEES GROUP BY job_id; 

-----------------------------------------------------------------------------------

--8. HAVING Clause

SELECT department_id , sum(salary) FROM EMPLOYEES GROUP BY department_id HAVING sum(salary) >50000;

-----------------------------------------------------------------------------------

--9. AVG Function (Advanced)

SELECT AVG(COMMISSION_PCT)FROM EMPLOYEES;

-----------------------------------------------------------------------------------

--10. COUNT Function (Advanced)

SELECT COUNT(*) FROM EMPLOYEES where SALARY >10000;


-----------------------------------------------------------------------------------

--11. MAX and MIN Together

SELECT job_id, MAX(SALARY),min(SALARY) FROM EMPLOYEES GROUP BY job_id; 

-----------------------------------------------------------------------------------

--12. SUM Function (Advanced)

SELECT manager_id ,sum(salary)FROM EMPLOYEES GROUP BY manager_id;


-----------------------------------------------------------------------------------


--13. GROUP BY with Multiple Columns

SELECT department_id , job_id ,sum(salary)FROM EMPLOYEES GROUP BY department_id , job_id;


-----------------------------------------------------------------------------------

--14. HAVING with COUNT

SELECT job_id , COUNT(*) FROM EMPLOYEES GROUP BY job_id HAVING  COUNT(*)>5;


-----------------------------------------------------------------------------------

--15. Using Aggregate Functions Together

SELECT department_id , COUNT(*) ,AVG(salary) ,MAX(SALARY),min(SALARY) FROM EMPLOYEES GROUP BY department_id;

-----------------------------------------------------------------------------------

--16. Complex HAVING

SELECT department_id, AVG(salary) ,COUNT(*) FROM EMPLOYEES GROUP BY department_id HAVING AVG(salary)>8000 AND  COUNT(*)<10;

-----------------------------------------------------------------------------------


--17. Nested Aggregation

SELECT department_id, sum(salary)FROM EMPLOYEES GROUP BY department_id ORDER BY sum(salary) DESC FETCH FIRST 1 ROW ONLY;


-----------------------------------------------------------------------------------

--18. Using Aliases with Aggregates

SELECT department_id,sum(salary)as Total_Salary,AVG(salary) as Average_Salary FROM EMPLOYEES GROUP BY department_id;












