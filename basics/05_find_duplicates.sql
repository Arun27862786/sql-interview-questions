/*
Question:
How do you find duplicate rows in a table?

Answer:
Use GROUP BY with HAVING to detect duplicates.
*/

-- Example: Find duplicate emails
SELECT email, COUNT(*) AS count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;
