USE employees;

SELECT 
    M.dept_no, M.emp_no, D.dept_name
FROM
    dept_manager_dup M
        INNER JOIN
    departments_dup D ON M.dept_no = D.dept_no
ORDER BY M.dept_no;


## Extract a list containing information about all manager's employee number, first and last name, department number and hire date

SELECT * FROM dept_manager;

SELECT * FROM employees;

SELECT 
    e.emp_no, e.first_name, e.last_name, d.dept_no, e.hire_date
FROM
    dept_manager d
        INNER JOIN
    employees e ON d.emp_no = e.emp_no
ORDER BY d.emp_no;