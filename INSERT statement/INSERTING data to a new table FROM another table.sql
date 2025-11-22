SELECT * FROM departments;

# creating a new table
CREATE TABLE departments_dup
(
	dept_no CHAR(4) NOT NULL,
    dept_name VARCHAR(40) NOT NULL
);

# Inserting the values to departments_dup FROM departments.

INSERT INTO departments_dup(dept_no, dept_name)
SELECT * FROM departments;


SELECT * FROM departments_dup;



INSERT INTO departments
VALUES
(
	'd010',
    'Business Analysis'
);

SELECT * FROM departments ORDER BY dept_no;