USE employees;

SELECT first_name, COUNT(first_name) AS COUNT
FROM employees
GROUP BY first_name
ORDER BY first_name DESC;

# Write a query that obtains tow columns. The first column must contain annual salaries higher than 80,000 dollars. The second 
# column, renamed to "emps_with_same_salary" must show the number of employees contracted to that salary. LAstly, sort the output by the first column.

SELECT 
    salary, COUNT(salary) AS emps_with_same_salary
FROM
    salaries
WHERE
    salary > 80000
GROUP BY salary
ORDER BY salary;