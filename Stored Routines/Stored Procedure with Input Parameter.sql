SET SESSION sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));


USE employees;

DROP PROCEDURE IF EXISTS emp_avg_salary;

DELIMITER $$
USE employees $$
CREATE PROCEDURE emp_avg_salary(IN p_emp_no INTEGER)  # IN represents INPUT, p_emp_no ---> 'p' stands for parameter.
BEGIN
SELECT
	e.first_name, e.last_name, AVG(s.salary)
FROM
	employees e
    JOIN 
    salaries s ON e.emp_no = s.emp_no
WHERE e.emp_no = p_emp_no
GROUP BY e.emp_no;
END $$
DELIMITER ;