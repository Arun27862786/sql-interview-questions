/*
Question:
What is the difference between INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN?

Answer:
- INNER JOIN: Returns only rows that have matching values in both tables.
- LEFT JOIN: Returns all rows from the left table, with NULLs if no match exists in the right table.
- RIGHT JOIN: Returns all rows from the right table, with NULLs if no match exists in the left table.
- FULL OUTER JOIN: Returns all rows from both tables, with NULLs where no match exists.
*/

-- Example:
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN courses c ON s.course_id = c.id;
-- This query returns only students who are enrolled in a course.

SELECT s.student_name, c.course_name
FROM students s
LEFT JOIN courses c ON s.course_id = c.id;
-- This query returns all students, including those not enrolled in any course.


SELECT s.student_name, c.course_name
FROM students s
RIGHT JOIN courses c ON s.course_id = c.id;
-- This query returns all courses, including those with no students enrolled.

SELECT s.student_name, c.course_name
FROM students s 
FULL OUTER JOIN courses c ON s.course_id = c.id;
-- This query returns all students and all courses, with NULLs where there are no matches.

-- Note: FULL OUTER JOIN may not be supported in all SQL databases.