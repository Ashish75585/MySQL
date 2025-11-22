-- SELECT 
--     e.gender,
--     d.dept_name,
--     ROUND(AVG(s.salary), 2) AS salary,
--     calender_year
-- FROM
--     t_employees e
--         JOIN
--     t_salaries s ON e.emp_no = s.emp_no
--         JOIN
--     t_dept_emp de ON de.emp_no = e.emp_no
--         JOIN
--     t_departments d ON de.dept_no = d.dept_no
--         CROSS JOIN
--     (SELECT 
--         YEAR(from_date) AS calender_year
--     FROM
--         t_salaries
--     GROUP BY calender_year
--     HAVING calender_year <= 2002) a
-- GROUP BY d.dept_no, e.gender, calender_year
-- ORDER BY d.dept_no;


SELECT 
    e.gender,
    d.dept_name,
    ROUND(AVG(s.salary), 2) AS salary,
    YEAR(s.from_date) AS calender_year
FROM
    t_employees e
        JOIN
    t_salaries s ON e.emp_no = s.emp_no
        JOIN
    t_dept_emp de ON de.emp_no = e.emp_no
        JOIN
    t_departments d ON de.dept_no = d.dept_no
GROUP BY d.dept_no, e.gender, calender_year
HAVING calender_year <= 2002
ORDER BY d.dept_no;