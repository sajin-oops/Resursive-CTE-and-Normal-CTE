 -- Recursive CTE

/*

what is a Recursive CTE?
A Recursive CTE is a SQL query that calls itself repeatedly until a stopping condition is reached.

Think of it like a loop in Python.
- Normal CTE → Executes a query and returns results.
- Recursive CTE → Repeats a query using its previous result.

*/


-- Example query
WITH RECURSIVE numbers AS(
	SELECT 1 AS num

	UNION ALL

	SELECT num + 1
	FROM numbers
	WHERE num < 5
)
SELECT * FROM numbers;


-- another example query
WITH RECURSIVE numbers AS(
	SELECT 2 AS num

	UNION ALL

	SELECT num + 1
	FROM numbers
	WHERE num < 10
)
SELECT * FROM numbers;


-- another example query
WITH RECURSIVE numbers AS(
	SELECT 2 AS num

	UNION ALL

	SELECT num + 2
	FROM numbers
	WHERE num < 10 
)
SELECT * FROM numbers;

/*

A Recursive CTE is a SQL query that repeatedly executes a query using its previous result until the stopping condition becomes false


*/

ALTER TABLE employees ADD COLUMN manager_id INT;

SELECT * FROM employees;

-- Correcting employee id
UPDATE employees
SET employee_id = 4 
where name = 'Sky';


-- Assigning managers
UPDATE employees 
SET manager_id = 1
WHERE name = 'Gun';

UPDATE employees 
SET manager_id = 2
WHERE name = 'Cloud';

UPDATE employees 
SET manager_id = 3
WHERE name = 'Sky';


WITH RECURSIVE employee_hierarchy AS (

	SELECT employee_id,name,manager_id,
	1 AS level 
	FROM employees WHERE manager_id IS NULL

	UNION ALL

	SELECT e.employee_id,e.name,e.manager_id,eh.level + 1
	FROM employees e
	JOIN employee_hierarchy eh
	ON e.manager_id = eh.employee_id 
)
SELECT * FROM employee_hierarchy;


	
SELECT employee_id,name,manager_id,
1 AS level 
FROM employees WHERE manager_id IS NULL


SELECT * FROM employees;


--Find all employees reporting to a particular manager

WITH RECURSIVE employee_hierarchy AS(

	SELECT employee_id,name,salary,manager_id,
	1 AS level
	FROM employees
	WHERE name = 'Gun'

	UNION ALL

	SELECT e.employee_id,e.name,e.salary,e.manager_id,eh.level + 1
	FROM employees e
	JOIN employee_hierarchy eh
	ON e.manager_id = eh.employee_id
)
SELECT * FROM employee_hierarchy;

-- Let's go deeper
-- A recursive CTE has two parts the anchor(runs once) and the recursive member(runs repeatedly)
-- The key point is that each round sees only the rows from the previous round, not everything collected so far

--Normal CTE
WITH employee_cte AS(
	SELECT * FROM employees WHERE salary > 80000
)
SELECT * FROM employee_cte


-- Calculate average salary
WITH avg_salary AS(
	SELECT AVG(salary) AS avg_salary FROM employees
)
SELECT * FROM avg_salary;


-- Find employees earning above average salary
WITH avg_salary AS(
	SELECT AVG(salary) AS average 								
	FROM employees
)
SELECT * FROM employees
WHERE salary >(SELECT average FROM avg_salary);


-- Count employees under each manager
WITH manager_count AS(
	SELECT manager_id,COUNT(*) AS total_employees
	FROM employees
	WHERE manager_id IS NOT NULL 
	GROUP BY manager_id 
)
SELECT * FROM manager_count;


SELECT * FROM employees;

-- Find the highest-paid employee
WITH highest_paid AS(
	SELECT * FROM employees
	ORDER BY salary DESC LIMIT 1
)
SELECT * FROM highest_paid;



-- Find employees whose salary is greater than 60,000 using a CTE.
WITH above_60000 AS(
	SELECT * FROM employees 
	WHERE salary >= 60000
)
SELECT * FROM above_60000;
 

-- Find employees whose salary is below the average salary.
WITH avg_salary AS(
	SELECT AVG(salary) AS average_salary FROM employees
)
SELECT * FROM employees WHERE salary < (SELECT average_salary FROM avg_salary);
  
SELECT * FROM employees;

-- Find the second-highest salary using a CTE.
WITH second_highest AS(

	SELECT * FROM employees 
	ORDER BY salary DESC OFFSET 1 LIMIT 1
)
SELECT * FROM second_highest;



-- Count the total number of employees using a CTE.
WITH total_employees AS(
	SELECT COUNT(employee_id) AS total_employee_count
	FROM employees
)
SELECT * FROM total_employees;

-- Find employees who earn more than their manager.
WITH earn_more_than_manager AS(
	SELECT e.employee_id,
	e.name AS employee_name,
	e.salary AS employee_salary,
	m.name AS manager_name,
	m.salary AS manager_salary
	FROM employees e
	JOIN employees m ON e.manager_id = m.employee_id
)
SELECT * FROM earn_more_than_manager;


--Working query 
WITH earn_more_than_manager AS(
	SELECT e.employee_id,
	e.name AS employee_name,
	e.salary AS employee_salary,
	m.name AS manager_name,
	m.salary AS manager_salary
	FROM employees e
	JOIN employees m ON e.manager_id = m.employee_id
)
SELECT * FROM earn_more_than_manager
WHERE employee_salary > manager_salary;


SELECT * FROM employees;



WITH manager_avg_salary AS(
	SELECT m.employee_id AS manager_id,
	m.name AS manager_name,
	AVG(e.salary) AS avg_employee_salary
	FROM employees m
	JOIN employees e
	ON e.manager_id = m.employee_id
	GROUP BY m.employee_id,m.name
)
SELECT * FROM manager_avg_salary;


SELECT * FROM employees;














