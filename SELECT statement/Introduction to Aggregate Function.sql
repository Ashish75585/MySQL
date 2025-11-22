USE employees;

SELECT COUNT(emp_no) FROM employees;


# Using COUNT + DISTINCT

SELECT 
    COUNT(DISTINCT (first_name))
FROM
    employees;


# How many annual contracts with a value higher than or equal to $100,000 have been registered in the salaries table?
SELECT COUNT(*) FROM salaries WHERE salary >= 100000;
    
# How  many managers do we have in the "employees" dataset?
SELECT COUNT(*) FROM dept_manager; 