USE employees;

DROP PROCEDURE IF EXISTS emp_avg_salary_out;

DELIMITER $$
CREATE PROCEDURE emp_avg_salary_out(in p_emp_no INTEGER, out p_avg_salary DECIMAL(10,2))
BEGIN
SELECT 
	AVG(s.salary)
    INTO p_avg_salary FROM
    employees e
    JOIN
    salaries s ON e.emp_no = s.emp_no
    WHERE e.emp_no = p_emp_no;
END $$
DELIMITER ;


## Exercise
## Create a procedure called 'emp_info' that uses as parameters the first and the last name of an individual, and returns their employee number.alter

DELIMITER $$
CREATE PROCEDURE emp_info(in p_first_name CHAR(10), in p_last_name CHAR(10), out p_emp_no INTEGER)
BEGIN
SELECT 
	emp_no
    INTO p_emp_no FROM
    employees
    WHERE first_name = p_first_name AND last_name = p_last_name;
END $$
DELIMITER ;