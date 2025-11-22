SET SESSION sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));


# 1. GROUP BY

SELECT 
    *
FROM
    salaries
GROUP BY emp_no;

# Only return a single value for each emp_no hence, reducing the number of records retrived.



# 2. PARTITION BY

SELECT
	emp_no,
    salary,
    ROW_NUMBER() OVER (PARTITION BY emp_no ORDER BY salary DESC) AS row_num
FROM
	salaries;
# returns the all values.


# Using both in a same query
SELECT 
	a.emp_no,
    MAX(salary) AS max_salary FROM (
    SELECT emp_no, salary, ROW_NUMBER() OVER w AS row_num
    FROM 
		salaries
	WINDOW w AS (PARTITION BY emp_no ORDER BY salary DESC)) as a
    GROUP BY emp_no;
    
    

# Obtaining the same result as above query without using window function
SELECT a.emp_no, MAX(salary) AS max_salary FROM(
SELECT emp_no, salary
FROM salaries) a
GROUP BY emp_no;


# Exercise - 1
SELECT a.emp_no, MIN(salary) as min_salary FROM(
SELECT emp_no, salary, ROW_NUMBER() OVER w AS row_num
FROM salaries
WINDOW w AS (PARTITION BY emp_no ORDER BY salary)) as a
GROUP BY emp_no;

# Exercise - 2
SELECT a.emp_no, MIN(salary) as min_salary FROM(
SELECT emp_no, salary, ROW_NUMBER() OVER (PARTITION BY emp_no ORDER BY salary) AS row_num
FROM salaries) as a
GROUP BY emp_no;

# Exercise - 3
SELECT a.emp_no, MIN(salary) as min_salary FROM(
SELECT * FROM salaries) as a
GROUP BY emp_no;

# Exercise - 4
SELECT emp_no, salary
FROM(
SELECT emp_no, salary, ROW_NUMBER() OVER(PARTITION BY emp_no ORDER BY salary) AS row_num
FROM salaries) AS a
WHERE row_num = 1;
