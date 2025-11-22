SELECT 
    dm.*, d.*
FROM
    dept_manager dm
        CROSS JOIN
    departments d
ORDER BY dm.emp_no , d.dept_no;

-- without CROSS JOIN we can obtain the same result
SELECT 
    dm.*, d.*
FROM
    dept_manager dm,
    departments d
ORDER BY dm.emp_no , d.dept_no;


-- can also be written with just JOIN keyword without ON keyword. ---> NOT THE BEST PRACTICE
SELECT 
    dm.*, d.*
FROM
    dept_manager dm
        JOIN
    departments d
ORDER BY dm.emp_no , d.dept_no;


-- combining CROSS JOIN and JOIN
SELECT 
    e.*, d.*
FROM
    departments d
        CROSS JOIN
    dept_manager dm
        JOIN
    employees e ON dm.emp_no = e.emp_no
WHERE
    d.dept_no <> dm.dept_no
ORDER BY dm.emp_no , d.dept_no;


# Assignment
SELECT dm.*, d.*
FROM dept_manager dm
CROSS JOIN departments d
WHERE d.dept_no = 'd009';


# Assignment
SELECT e.*, d.*
FROM employees e 
CROSS JOIN departments d WHERE e.emp_no <= 10010 ORDER BY e.emp_no, d.dept_no;