USE employees;

SELECT * FROM dept_manager;

-- select the first and last name from the "Employees" table for the same 
-- employee numbers that can be found in the "department manager" table.

SELECT 
    e.first_name, e.last_name
FROM
    employees e
WHERE
    e.emp_no IN (SELECT 
            dm.emp_no
        FROM
            dept_manager dm);
            
            
# Extract the information about all department managers who were hired between the 1st of January 1990 and the 1st of January 1995;

SELECT 
    *
FROM
    employees e
WHERE
    hire_date BETWEEN '1990-01-01' AND '1995-01-01'
        AND e.emp_no IN (SELECT 
            dm.emp_no
        FROM
            dept_manager dm);
            
            
SELECT 
    *
FROM
    dept_manager
WHERE
    emp_no IN (SELECT 
            emp_no
        FROM
            employees
        WHERE
            hire_Date BETWEEN '1990-01-01' AND '1995-01-01');
            
            
SELECT 
    dm.emp_no, dm.dept_no, dm.from_date
FROM
    dept_manager dm
WHERE
    dm.emp_no IN (SELECT 
            e.emp_no
        FROM
            employees e
        WHERE
            e.birth_date > '1995-01-01');
            