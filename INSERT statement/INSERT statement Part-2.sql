USE employees;

INSERT INTO employees
(
	 birth_date, 
     emp_no, 
     first_name, 
     last_name, 
     gender, 
     hire_date
)
VALUES
(
	 '1973-03-26',
     999902,
    'Patricia',
    'Lawrence',
    'F',
    '2005-01-01'
);

SELECT * FROM employees ORDER BY emp_no DESC;


# WE can also insert the values without mentioning the column names.

INSERT INTO employees
VALUES
(
	999903,
    '1977-09-14',
    'Johnathan',
    'Creek',
    'M',
    '1999-01-01'
);


SELECT * FROM titles;

INSERT INTO titles
(
	emp_no,
    title,
    from_date
)
VALUES
(
	999903,
    'Senior Engineer',
    '1997-10-01'
);

SELECT * FROM titles ORDER BY emp_no DESC;


SELECT * FROM dept_emp ORDER BY emp_no DESC;

INSERT INTO dept_emp
VALUES
(
	999903,
    'd005',
    '1997-10-01',
    '9999-01-01'
);