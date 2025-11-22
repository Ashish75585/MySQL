USE employees;

SELECT
	d.dept_no,
    d.dept_name,
    dm.emp_no,
    RANK() OVER w AS department_salary_ranking,
    s.salary,
    s.from_date AS salary_from_date,
    s.to_date AS salary_to_date,
    dm.from_date AS dept_manager_from_date,
    dm.to_date AS dept_manager_to_date
FROM 
	dept_manager dm
    JOIN
    salaries s ON dm.emp_no = s.emp_no
		AND s.from_date BETWEEN dm.from_date AND dm.to_date
        AND s.to_Date BETWEEN dm.from_date AND dm.to_date
    JOIN
    departments d ON dm.dept_no = d.dept_no
WINDOW w AS (PARTITION BY dm.dept_no ORDER BY s.salary DESC);



# Exercise - 1
SELECT 
    emp_no, salary, RANK() OVER(PARTITION BY emp_no ORDER BY salary DESC) AS rank_num
FROM
    salaries
WHERE
    emp_no BETWEEN 10500 AND 10600;
    
# ALternate solution using JOINS
SELECT e.emp_no,
RANK() OVER w AS employees_salary_ranking,
s.salary
FROM 
employees e 
JOIN salaries s ON s.emp_no = e.emp_no
WHERE e.emp_no BETWEEN 10500 AND 10600
WINDOW w AS (PARTITION BY e.emp_no ORDER BY s.salary DESC);



# Exercise - 2
SELECT
	e.emp_no,
    s.salary,
    DENSE_RANK() OVER w AS row_num,
    YEAR(s.from_date) - YEAR(e.hire_date) AS years_from_start
FROM employees e 
JOIN salaries s ON e.emp_no = s.emp_no
WHERE e.emp_no BETWEEN 10500 AND 10600 AND s.from_date - e.hire_date >= 5
WINDOW w AS (PARTITION BY e.emp_no ORDER BY s.salary DESC);