/*
Question:
How do you find the Nth highest salary from an Employee table?

Answer:
We can use ORDER BY with OFFSET, or ROW_NUMBER/RANK in SQL.
*/

-- Example (3rd highest salary using OFFSET):
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
OFFSET 2 ROWS FETCH NEXT 1 ROW ONLY;

-- Example (using RANK):
SELECT salary
FROM (
    SELECT salary, RANK() OVER (ORDER BY salary DESC) AS rank
    FROM employees
) t
WHERE rank = 3;
