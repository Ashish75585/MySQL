USE employees;

# Calculating the average salary
SELECT 
    AVG(salary) AS avg_salary
FROM
    salaries;
    
# Obtaining the list of highest salary contract of each female employee
SELECT
	s.emp_no,
    MAX(s.salary) AS highest_salary
FROM salaries s
JOIN employees e ON e.emp_no = s.emp_no AND e.gender = 'F'
GROUP BY s.emp_no;
# Adding a condition in an "ON" clause is not related to the matching cloumns. 


# Writing the above query using WHERE clause
SELECT 
    s.emp_no, MAX(s.salary) AS highest_salary
FROM
    salaries s
        JOIN
    employees e ON e.emp_no = s.emp_no
WHERE
    e.gender = 'F'
GROUP BY s.emp_no;


# Using multiple subclauses
WITH cte1 AS (
	SELECT AVG(salary) AS avg_salary FROM salaries),
cte2 AS (
	SELECT s.emp_no, MAX(s.salary) AS f_highest_salary
    FROM salaries s 
    JOIN
    employees e ON s.emp_no = e.emp_no AND e.gender = 'F' 
	GROUP BY s.emp_no)
SELECT
	SUM(CASE
			WHEN c2.f_highest_salary > c1.avg_salary THEN 1 ELSE 0 END) AS f_highest_salary_above_avg,
	COUNT(e.emp_no) AS total_no_female_employees
FROM employees e 
JOIN cte2 c2 ON c2.emp_no = e.emp_no
CROSS JOIN cte1 c1;


