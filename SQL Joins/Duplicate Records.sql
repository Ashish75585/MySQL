# Disable the ONLY_FULL_GROUP_BY mode.
SET SESSION sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));


-- Check current SQL modes 
SELECT @@GLOBAL.sql_mode;

# duplicate records
INSERT INTO dept_manager_dup
VALUES ('110228', 'd003', '1992-03-21', '9999-01-01');

INSERT INTO departments_dup
VALUES ('d009', 'Customer Service');


# check both tables
SELECT * FROM dept_manager_dup ORDER BY dept_no ASC;

SELECT * FROM departments_dup ORDER BY dept_no ASC;

# inner join
SELECT 
    m.dept_no, m.emp_no, d.dept_name
FROM
    dept_manager_dup m
        JOIN
    departments_dup d ON m.dept_no = d.dept_no
GROUP BY m.emp_no
ORDER BY dept_no;