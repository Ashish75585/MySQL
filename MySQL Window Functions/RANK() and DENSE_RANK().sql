USE employees;

SELECT emp_no, salary, ROW_NUMBER() OVER w AS row_num
FROM salaries
WHERE emp_no = 10001
WINDOW w AS (PARTITION BY emp_no ORDER BY salary DESC);

SELECT emp_no, (COUNT(salary) - COUNT(DISTINCT salary)) as diff
FROM
	salaries
GROUP BY emp_no
HAVING diff > 0
ORDER BY emp_no;

SELECT * FROM salaries WHERE emp_no = 11839;

# RANK()

SELECT emp_no, salary, RANK() OVER w AS rank_num
FROM salaries
WHERE emp_no = 11839
WINDOW w AS (PARTITION BY emp_no ORDER BY salary DESC);

# DENSE RANK()
SELECT emp_no, salary, DENSE_RANK() OVER w AS rank_num
FROM salaries
WHERE emp_no = 11839
WINDOW w AS (PARTITION BY emp_no ORDER BY salary DESC);


# Exercise - 1
SELECT emp_no, salary,
DENSE_RANK() OVER w as rank_num
FROM salaries
WHERE emp_no = 10560
WINDOW w AS (PARTITION BY emp_no ORDER BY salary DESC);


# Exercise - 2
SELECT s.emp_no, COUNT(salary) as no_of_salary_contracts
FROM salaries s 
JOIN dept_manager dm ON s.emp_no = dm.emp_no
GROUP BY s.emp_no 
ORDER BY s.emp_no;


# Exercise - 3
SELECT emp_no, salary, RANK() OVER (ORDER BY salary DESC) AS rank_num
FROM salaries
WHERE emp_no = 10560;


# Exercise - 4
SELECT emp_no, salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rank_num
FROM salaries
WHERE emp_no = 10560;