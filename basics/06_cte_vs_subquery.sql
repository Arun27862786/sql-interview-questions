/*
Question:
What is the difference between CTE and Subquery?

Answer:
- CTE (Common Table Expression): Improves readability, can be reused multiple times in the same query.
- Subquery: Nested query inside another query, harder to reuse.
*/

-- Example using CTE:
WITH high_salary AS (
    SELECT employee_id, salary FROM employees WHERE salary > 10000
)
SELECT * FROM high_salary;

-- Example using Subquery:
SELECT *
FROM (SELECT employee_id, salary FROM employees WHERE salary > 10000) t;
-- Note: CTEs can be recursive, while subqueries cannot.
-- CTEs can be referenced multiple times in the main query, while subqueries are typically used once.
-- CTEs are defined at the beginning of the query, improving readability.
-- Subqueries can be placed in various parts of the main query (SELECT, FROM, WHERE, etc.), which can sometimes reduce readability.
-- Performance-wise, both CTEs and subqueries are optimized similarly by the SQL engine.
-- However, in some cases, CTEs may lead to better optimization opportunities.
-- CTEs are supported in most modern SQL databases, but some older systems may not support them.
-- Subqueries are widely supported across all SQL databases.
-- CTEs can be recursive, allowing for hierarchical data queries.
-- Subqueries cannot be recursive.
-- CTEs can be more efficient for complex queries that require multiple references to the same result set.
-- Subqueries can sometimes lead to less efficient execution plans if not used carefully.
-- CTEs can be easier to debug and maintain due to their structure.
-- Subqueries can be harder to debug, especially if nested deeply.
-- CTEs can be used to break down complex queries into simpler parts.
-- Subqueries can sometimes lead to more complex and harder-to-read queries.
-- CTEs can be used to create temporary result sets that can be referenced within the main query.
-- Subqueries are typically used for filtering or transforming data within a single query context.  
-- CTEs can improve performance in scenarios where the same result set is needed multiple times.
-- Subqueries may lead to repeated execution of the same logic if used multiple times.
-- CTEs can be more flexible in terms of structure and organization of complex queries.
-- Subqueries can sometimes lead to less optimal execution plans if not structured properly.