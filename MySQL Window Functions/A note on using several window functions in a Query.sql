USE employees;

SELECT emp_no, salary,
-- ROW_NUMBER() OVER() AS row_num1, 
ROW_NUMBER() OVER(PARTITION BY emp_no) AS row_num2,
ROW_NUMBER() OVER(PARTITION BY emp_no ORDER BY salary DESC) AS row_num3
-- ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_num4
FROM salaries;

# USE only window specifications requiring identical partitions


# Exercise - 1
SELECT 
	dm.emp_no, 
	s.salary,
    ROW_NUMBER() OVER() AS row_num1,
    ROW_NUMBER() OVER(PARTITION BY emp_no ORDER BY s.salary) AS row_num2
FROM dept_manager dm
JOIN salaries s ON dm.emp_no = s.emp_no
ORDER BY row_num1, emp_no, salary ASC;



# Exercise - 2
SELECT
	dm.emp_no,
    s.salary,
    ROW_NUMBER() OVER(PARTITION BY emp_no ORDER BY s.salary ASC) AS row_1,
    ROW_NUMBER() OVER(PARTITION BY emp_no ORDER BY s.salary DESC) AS row_2
FROM dept_manager dm
JOIN salaries s ON dm.emp_no = s.emp_no;