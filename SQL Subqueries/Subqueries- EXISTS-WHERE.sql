SELECT 
    e.first_name, e.last_name
FROM
    employees e
WHERE
    EXISTS( SELECT 
            *
        FROM
            dept_manager dm
        WHERE
            dm.emp_no = e.emp_no);
            
-- Adding ORDER BY
SELECT 
    e.first_name, e.last_name
FROM
    employees e
WHERE
    EXISTS( SELECT 
            *
        FROM
            dept_manager dm
        WHERE
            dm.emp_no = e.emp_no
        ORDER BY emp_no);
        
        
-- IT is recommended to use ORDER BY outside of the subqueries
SELECT 
    e.first_name, e.last_name
FROM
    employees e
WHERE
    EXISTS( SELECT 
            *
        FROM
            dept_manager dm
        WHERE
            dm.emp_no = e.emp_no)
ORDER BY emp_no;


-- SELECT the entire information for all employees whose job title is "Assistant Engineer".
SELECT 
    e.*
FROM
    employees e
WHERE
    EXISTS( SELECT 
            t.title
        FROM
            titles t
        WHERE
            t.emp_no = e.emp_no AND t.title = 'Assistant Engineer');
            
