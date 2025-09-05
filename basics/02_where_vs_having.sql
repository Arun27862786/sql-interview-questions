/*
Question:
What is the difference between WHERE and HAVING?

Answer:
- WHERE filters rows before grouping.
- HAVING filters groups after aggregation.
*/

-- Example: Get departments having more than 3 employees
SELECT department_id, COUNT(*) AS total_employees
FROM employees
WHERE salary > 5000
GROUP BY department_id
HAVING COUNT(*) > 3;
-- This query first filters employees with a salary greater than 5000 using WHERE,
-- then groups them by department_id, and finally filters those groups to include only
-- departments with more than 3 employees using HAVING.

-- Example: Get employees with salary greater than 5000
SELECT department_id, COUNT(*) AS total_employees
FROM employees
WHERE salary > 5000
GROUP BY department_id;
-- This query filters employees with a salary greater than 5000 using WHERE,

-- then groups them by department_id and counts the number of employees in each department.

-- Note: You cannot use WHERE to filter on aggregate functions like COUNT, SUM, AVG, etc.