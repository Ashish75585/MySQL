USE employees_mod;

DELIMITER //
CREATE PROCEDURE average_salary(IN min_salary FLOAT, IN max_salary FLOAT)

BEGIN

	SELECT 
		d.dept_name, e.gender, AVG(s.salary) AS avg_salary
	FROM
		t_employees e
			JOIN
		t_salaries s ON s.emp_no = e.emp_no
			JOIN
		t_dept_emp de ON de.emp_no = e.emp_no
			JOIN
		t_departments d ON d.dept_no = de.dept_no
	WHERE
		s.salary BETWEEN min_salary AND max_salary
	GROUP BY d.dept_name , e.gender
	ORDER BY d.dept_no;
END //
DELIMITER ;


CALL average_salary(50000, 90000);