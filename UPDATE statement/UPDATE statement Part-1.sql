USE employees;

SELECT 
    *
FROM
    employees
WHERE
    emp_no = 999901;
    
    
# Upating the record
UPDATE employees
SET 
	first_name = 'Stella',
    last_name = 'Parkinson',
    birth_Date = '1990-12-31',
    gender='F'
WHERE emp_no = 999901;