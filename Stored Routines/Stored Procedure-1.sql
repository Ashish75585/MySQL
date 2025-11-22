USE employees;

DROP PROCEDURE IF EXISTS select_employees;

DELIMITER $$
CREATE PROCEDURE select_employees()
BEGIN
		SELECT * FROM employees
        LIMIT 1000;
END$$
DELIMITER ;

CALL employees.select_employees();


## Exercise
# Create a procedure that will provide the average salary of all employees;

DELIMITER //
CREATE PROCEDURE avg_salary()
BEGIN
	SELECT AVG(salary) as average_salary FROM salaries;
END //
DELIMITER ;

call avg_salary();

