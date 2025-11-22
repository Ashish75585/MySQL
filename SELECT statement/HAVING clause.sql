SELECT first_name, COUNT(first_name) AS name_count
FROM employees
GROUP BY first_name
HAVING name_count>250
ORDER BY first_name;

# Select all employees whose average salary is higher than $120,000 per annum

SELECT emp_no, AVG(salary) AS avg_salary
FROM salaries
GROUP BY emp_no
HAVING avg_salary > 120000
ORDER BY emp_no;

