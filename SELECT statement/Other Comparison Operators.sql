USE employees;

SELECT * FROM employees WHERE first_name != 'Mark';

# The above statement can also be written as....
SELECT * FROM employees WHERE first_name <> 'Mark';

# Greater than Operator
SELECT * FROM employees WHERE hire_Date > '2000-01-01';


SELECT * FROM employees WHERE hire_date >= '2000-01-01' AND gender='F';