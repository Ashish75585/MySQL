SELECT 
    *
FROM
    employees
WHERE
    hire_date BETWEEN '1990-01-01' AND '2000-01-01';
    
    
SELECT 
    *
FROM
    employees
WHERE
    hire_date NOT BETWEEN '1990-01-01' AND '2000-01-01';
    
    
# applying BETWEEN...AND.. operator to number.
SELECT * FROM salaries WHERE salary BETWEEN 66000 AND 70000;


# applying BETWEEN...AND.. operator to string.
SELECT dept_name FROM departments WHERE dept_no BETWEEN 'd003' AND 'd006'; 