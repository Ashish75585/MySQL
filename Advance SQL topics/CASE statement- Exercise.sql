USE employees;

## Exercise-1
SELECT * FROM employees WHERE emp_no > 109990;

SELECT * FROM dept_manager;


SELECT 
    e.emp_no,
    e.first_name,
    e.last_name,
    CASE
        WHEN dm.emp_no IS NOT NULL THEN 'Manager'
        ELSE 'Employee'
    END AS is_manager
FROM
    employees e
        LEFT JOIN
    dept_manager dm ON e.emp_no = dm.emp_no
WHERE
    e.emp_no > 109990;
    
    
## Excercise-2
SELECT 
    e.emp_no,
    e.first_name,
    e.last_name,
    MAX(s.salary) AS MAX_SALARY,
    MIN(s.salary) AS MIN_SALARY,
    MAX(s.salary) - MIN(s.salary) AS salary_difference,
    CASE
		WHEN MAX(s.salary) - MIN(s.salary) > 30000 THEN "Difference higher than 30000"
        ELSE "Difference not higher than 30000"
	END AS difference
FROM
    employees e
        JOIN
    dept_manager dm ON e.emp_no = dm.emp_no
        JOIN
    salaries s ON s.emp_no = dm.emp_no
GROUP BY e.emp_no;


# Exercise-3
SELECT * FROM employees ORDER BY emp_no LIMIT 100;

SELECT * FROM dept_emp ORDER BY emp_no LIMIT 100;


SELECT date_format(SYSDATE(), '%Y-%m-%d');


SELECT 
    e.emp_no,
    first_name,
    last_name,
    CASE
        WHEN de.to_date > DATE_FORMAT(SYSDATE(), '%Y-%m-%d') THEN 'Is still working'
        ELSE 'Not an employee anymore'
    END AS current_employee
FROM
    employees e
        JOIN
    dept_emp de ON e.emp_no = de.emp_no
ORDER BY e.emp_no
LIMIT 100;
