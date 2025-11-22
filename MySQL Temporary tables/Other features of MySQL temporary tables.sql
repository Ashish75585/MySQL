USE employees;

DROP TEMPORARY TABLE IF EXISTS f_highest_salaries;

CREATE temporary TABLE f_highest_salaries
SELECT 
	s.emp_no, MAX(s.salary) AS f_highest_salary
FROM
	salaries s 
		JOIN
	employees e ON e.emp_no = s.emp_no AND e.gender = 'F'
GROUP BY s.emp_no LIMIT 10;

SELECT 
    *
FROM
    f_highest_salaries;
    
    
# temporary tables can only be invoked once. So, it cannot be used with self-joins and UNION and UNION ALL opearators.
SELECT
	* 
FROM 
	f_highest_salaries f1
		JOIN
	f_highest_salaries f2;
    

SELECT 
    *
FROM
    f_highest_salaries f1 
UNION SELECT 
    *
FROM
    f_highest_salaries f2;
    
    
# We can use CTEs if we want to use temporary tables twice.

WITH cte AS (
	SELECT s.emp_no, MAX(salary) AS f_highest_salary
	FROM
		salaries s 
			JOIN 
		employees e ON e.emp_no = s.emp_no AND e.gender = 'F'
	GROUP BY s.emp_no
    LIMIT 10)
SELECT * FROM f_highest_salaries JOIN cte c;


WITH cte AS (
	SELECT s.emp_no, MAX(salary) AS f_highest_salary
	FROM
		salaries s 
			JOIN 
		employees e ON e.emp_no = s.emp_no AND e.gender = 'F'
	GROUP BY s.emp_no
    LIMIT 10)
SELECT * FROM f_highest_salaries UNION ALL SELECT * FROM cte;



CREATE TEMPORARY TABLE dates
SELECT 
	NOW() AS current_date_and_time,
    DATE_SUB(NOW(), INTERVAL 1 MONTH) AS a_month_earlier,
    DATE_ADD(NOW(), INTERVAL 1 YEAR) AS a_year_later;
	
    
SELECT * FROM dates;

SELECT * FROM dates d1 JOIN dates d2;

WITH cte AS (SELECT
	NOW() AS current_date_and_time,
    DATE_SUB(NOW(), INTERVAL 1 MONTH) AS a_month_earlier,
    DATE_SUB(NOW(), INTERVAL -1 YEAR) AS a_year_later)
SELECT * FROM dates d1 JOIN cte c;

WITH cte AS (SELECT
	NOW() AS current_date_and_time,
    DATE_SUB(NOW(), INTERVAL 1 MONTH) AS a_month_earlier,
    DATE_SUB(NOW(), INTERVAL -1 YEAR) AS a_year_later)
SELECT * FROM dates UNION ALL SELECT * FROM cte;


DROP TABLE IF EXISTS f_highest_salaries;
DROP TEMPORARY TABLE IF EXISTS dates;


SELECT * FROM salaries;
    
    