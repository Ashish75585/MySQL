USE employees;

# Exercise - 1
WITH cte AS (
SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT 
	SUM(CASE
			WHEN s.salary <= c.avg_salary THEN 1
            ELSE 0
		END) AS no_male_salaries_below_avg,
	COUNT(s.salary) AS total_no_of_salary_contracts
FROM salaries s 
JOIN
employees e ON e.emp_no = s.emp_no AND e.gender = 'M'
CROSS JOIN
cte c;

# Exercise - 2
WITH cte AS (
SELECT AVG(salary) AS avg_salary FROM salaries)
SELECT 
	SUM(CASE
			WHEN s.salary <= c.avg_salary THEN 1
            ELSE 0
		END) AS no_male_salaries_below_avg_using_sum,
	COUNT(CASE
			WHEN s.salary <= c.avg_salary THEN s.salary
            ELSE NULL
		END) AS no_male_salaries_below_avg_using_count,
	COUNT(s.salary) AS total_no_of_salary_contracts
FROM salaries s 
JOIN
employees e ON e.emp_no = s.emp_no AND e.gender = 'M'
CROSS JOIN
cte c;

# Exercise - 3
SELECT 
	SUM(CASE
			WHEN s.salary <= a.avg_salary THEN 1
            ELSE 0
		END) AS no_male_salaries_below_avg_using_sum,
	COUNT(CASE
			WHEN s.salary <= a.avg_salary THEN s.salary
            ELSE NULL
		END) AS no_male_salaries_below_avg_using_count,
	COUNT(s.salary) AS total_no_of_salary_contracts
FROM salaries s 
JOIN
employees e ON e.emp_no = s.emp_no AND e.gender = 'M'
CROSS JOIN
(SELECT AVG(salary) AS avg_salary FROM salaries) a;



