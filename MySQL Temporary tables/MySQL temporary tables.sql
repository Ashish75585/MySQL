USE employees;

CREATE TEMPORARY TABLE f_highest_salaries
SELECT 
	s.emp_no, MAX(s.salary) AS f_highest_salary
FROM
	salaries s 
		JOIN
	employees e ON e.emp_no = s.emp_no AND e.gender = 'F'
GROUP BY s.emp_no;


# Selecting the data from temprary table
SELECT 
    *
FROM
    f_highest_salaries;
    
    
SELECT 
    *
FROM
    f_highest_salaries WHERE emp_no  <= 10010;
    
# Dropping the temp_table
DROP TEMPORARY TABLE IF EXISTS f_highest_salaries;

