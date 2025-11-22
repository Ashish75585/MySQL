USE employees;
SELECT * FROM departments_dup ORDER BY dept_no;

COMMIT; # IT will save the data

UPDATE departments_dup
SET
	dept_no = 'd011',
    dept_name = 'Quality Control'; 
# Since there is no condition, the above statement will update the all the rows.

ROLLBACK;

COMMIT;