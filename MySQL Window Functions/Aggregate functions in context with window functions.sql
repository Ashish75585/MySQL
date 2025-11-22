USE employees;

SELECT 
    emp_no, salary, from_date, to_date
FROM
    salaries
WHERE
    to_date > SYSDATE();
    
# Error code: 1055
SELECT
	emp_no, salary, MAX(from_date), to_date
FROM
	salaries
WHERE to_date > SYSDATE()
GROUP BY emp_no;


SELECT 
    s1.emp_no, s.salary, s.from_date, s.to_date
FROM
    salaries s
        JOIN
    (SELECT 
        emp_no, MAX(from_date) AS from_date
    FROM
        salaries
    GROUP BY emp_no) s1 ON s.emp_no = s1.emp_no
WHERE
    s.to_date > SYSDATE()
        AND s.from_date = s1.from_date;
    
    
# Exercise - 1
SELECT 
    s1.emp_no, s.salary, s.from_date, s.to_date
FROM
    salaries s
        JOIN
    (SELECT 
        emp_no, MIN(from_date) AS from_date
    FROM
        salaries
    GROUP BY emp_no) s1 ON s1.emp_no = s.emp_no
WHERE
    s1.from_date = s.from_date;


SELECT 
    *
FROM
    dept_emp
LIMIT 1000;

SELECT * FROM dept_emp WHERE emp_no = 10010 ORDER BY from_date;

SELECT * FROM dept_emp WHERE emp_no = 10018 ORDER BY from_date;


SELECT 
	de.emp_no, de.dept_no, de.from_date, de.to_date
FROM
	dept_emp de
    JOIN
    (SELECT
		emp_no, MAX(from_date) AS from_date
	FROM dept_emp
    GROUP BY emp_no) de1 ON de1.emp_no = de.emp_no
WHERE
	de.to_date > SYSDATE()
    AND de.from_date = de1.from_date;
    



    
    



