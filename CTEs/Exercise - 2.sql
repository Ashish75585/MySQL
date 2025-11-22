USE employees;

WITH cte_avg_salary AS (
	SELECT AVG(salary) AS avg_salary FROM salaries),
cte_m_salary_below_avg AS (
	SELECT s.emp_no, MAX(s.salary) AS highest_salary_below_avg
    FROM salaries s 
		JOIN
		 employees e ON s.emp_no = e.emp_no AND e.gender = 'M'
	GROUP BY s.emp_no)
    
SELECT
		SUM(CASE 
				WHEN c2.highest_salary_below_avg < c1.avg_salary THEN 1 ELSE 0 END) AS m_highest_salary_below_avg
FROM cte_m_salary_below_avg c2
JOIN employees e ON c2.emp_no = e.emp_no
CROSS JOIN cte_avg_salary c1;