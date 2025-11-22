USE employees;

SELECT 
    first_name
FROM
    employees
WHERE
    hire_date > '1999-01-01'
GROUP BY first_name
HAVING COUNT(first_name) < 200 
order by first_name DESC;


# Select the employee numbers of all individuals whi have signed more than 1 contract after 1st of January 2000.

SELECT emp_no
FROM dept_emp
WHERE from_date > '2000-01-01'
GROUP BY emp_no
HAVING COUNT(emp_no) > 1
ORDER BY emp_no;