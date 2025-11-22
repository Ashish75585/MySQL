USE employees;

SELECT 
	AVG(salary) AS avg_salary
FROM salaries;


WITH cte AS ( SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT
SUM(CASE WHEN s.salary > c.avg_salary THEN 1 ELSE 0 END) AS no_female_salaries_above_avg,
COUNT(s.salary) AS total_no_of_salary_contracts
FROM
	salaries s 
    JOIN
    employees e ON s.emp_no = e.emp_no AND e.gender = 'F'
    CROSS JOIN
	cte c;
    
    
WITH cte AS (
	SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT * FROM cte;

# Below code will add the avg_salary AS seperate column in salaries table
WITH cte AS (
	SELECT AVG(salary) AS avg_salary FROM salaries)
    SELECT * FROM salaries s JOIN cte c;
    
WITH cte AS (
SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT * FROM salaries s JOIN employees e ON s.emp_no = e.emp_no AND e.gender = 'F'
JOIN cte c;


# MySQL interprets the JOIN used without an "ON" keyword as CROSS JOIN
WITH cte AS (
SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT
	SUM(CASE
			WHEN s.salary > c.avg_salary THEN 1
            ELSE 0
		END) AS no_female_salaries_above_avg,
	COUNT(s.salary) AS total_no_of_salary_contracts
FROM 
	salaries s
		JOIN
	employees e ON s.emp_no = e.emp_no AND e.gender = 'F'
		CROSS JOIN
	cte c;
 
 
 
# WE can obtain the same result without CTE.
SELECT
	SUM(CASE
			WHEN s.salary > a.avg_salary THEN 1
            ELSE 0
		END) AS no_female_salaries_above_avg,
	COUNT(s.salary) AS total_no_of_salary_contracts
FROM 
	salaries s
		JOIN
	employees e ON s.emp_no = e.emp_no AND e.gender = 'F'
		CROSS JOIN
	(SELECT AVG(salary) AS avg_salary FROM salaries) a;
    
    
# We can also use the COUNT() instead of SUM() to obtain the same result.
WITH cte AS (
SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT
	SUM(CASE
			WHEN s.salary > c.avg_salary THEN 1
            ELSE 0
		END) AS no_female_salaries_above_avg_using_sum,
	COUNT(CASE
			WHEN s.salary > c.avg_salary THEN s.salary
            ELSE NULL
		END) AS no_female_salaries_above_avg_using_count,
	COUNT(s.salary) AS total_no_of_salary_contracts
FROM 
	salaries s
		JOIN
	employees e ON s.emp_no = e.emp_no AND e.gender = 'F'
		CROSS JOIN
	cte c;
 

