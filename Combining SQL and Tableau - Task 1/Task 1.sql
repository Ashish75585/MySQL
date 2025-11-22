USE employees_mod;


SELECT
	YEAR(from_date) AS calender_year,
    gender,
    COUNT(*) AS num_of_employees
FROM t_employees te
JOIN  t_dept_emp tde ON te.emp_no = tde.emp_no
GROUP BY calender_year, gender
HAVING calender_year >= 1990
ORDER BY calender_year;