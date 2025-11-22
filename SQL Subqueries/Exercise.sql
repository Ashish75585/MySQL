SET SESSION sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));


DROP TABLE IF EXISTS emp_manager;

CREATE TABLE emp_manager(
	emp_no INT(11) NOT NULL,
    dept_no CHAR(4) NULL,
    manager_no INT(11) NOT NULL
);

INSERT INTO emp_manager
SELECT 
    A.*
FROM
    (SELECT 
        e.emp_no,
            de.dept_no,
            (SELECT 
                    emp_no
                FROM
                    dept_emp
                WHERE
                    emp_no = 110022) AS manager_no
    FROM
        employees e
    JOIN dept_emp de ON e.emp_no = de.emp_no
    WHERE
        e.emp_no <= 10020
    GROUP BY emp_no
    ORDER BY emp_no) AS A 
UNION SELECT 
    B.*
FROM
    (SELECT 
        e.emp_no,
            de.dept_no,
            (SELECT 
                    emp_no
                FROM
                    dept_emp
                WHERE
                    emp_no = 110039) AS manager_no
    FROM
        employees e
    JOIN dept_emp de ON e.emp_no = de.emp_no
    WHERE
        e.emp_no >= 10021 AND e.emp_no <= 10040
    GROUP BY emp_no
    ORDER BY emp_no) AS B 
UNION SELECT 
    C.*
FROM
    (SELECT 
        e.emp_no, de.dept_no, 110039 AS manager_no
    FROM
        employees e
    JOIN dept_emp de ON e.emp_no = de.emp_no
    WHERE
        e.emp_no = 110022
    GROUP BY emp_no) AS C 
UNION SELECT 
    D.*
FROM
    (SELECT 
        e.emp_no, de.dept_no, 110022 AS manager_no
    FROM
        employees e
    JOIN dept_emp de ON e.emp_no = de.emp_no
    WHERE
        e.emp_no = 110039
    GROUP BY emp_no) AS D;
    
COMMIT;