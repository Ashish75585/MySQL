SELECT * FROM departments_dup ORDER BY dept_no;

DELETE FROM departments_dup;

ROLLBACK;

SELECT * FROM departments;
DELETE FROM departments WHERE dept_no = 'd010';

