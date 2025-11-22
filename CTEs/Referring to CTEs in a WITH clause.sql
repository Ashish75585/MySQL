USE employees;

# WE can refer to a CTE defined earlier within a WITH clause. 
WITH emp_hired_from_jan_2000 AS (
	SELECT * FROM employees WHERE hire_date > '2000-01-01'),
highest_contract_salary_values AS (
	SELECT e.emp_no, MAX(s.salary) FROM salaries s JOIN emp_hired_from_jan_2000 e ON e.emp_no = s.emp_no GROUP BY e.emp_no)

SELECT * FROM highest_contract_salary_values;


# WE cannot refer to one that has been defined after. For example, following query will throw an error.

WITH highest_contract_salary_values AS (
	SELECT e.emp_no, MAX(s.salary) FROM salaries s JOIN emp_hired_from_jan_2000 e ON e.emp_no = s.emp_no GROUP BY e.emp_no),

emp_hired_from_jan_2000 AS (
	SELECT * FROM employees WHERE hire_date > '2000-01-01')


SELECT * FROM highest_contract_salary_values;