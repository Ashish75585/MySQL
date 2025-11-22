USE employees;

SELECT 
    d.dept_name, AVG(salary)
FROM
    departments d
        JOIN
    dept_manager m ON d.dept_no = m.dept_no
        JOIN
    salaries s ON m.emp_no = s.emp_no
GROUP BY d.dept_name
ORDER BY d.dept_no;


# How many male and female managers are there in the "employees" database;
SELECT gender, COUNT(gender)
FROM employees e 
JOIN 
dept_manager d
ON e.emp_no = d.emp_no
group by gender;