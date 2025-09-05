/*
Question:
What is the difference between UNION and UNION ALL?

Answer:
- UNION: Combines results from multiple SELECT statements and removes duplicates.
- UNION ALL: Combines results from multiple SELECT statements without removing duplicates (faster).
*/

-- Example:
SELECT city FROM customers
UNION
SELECT city FROM suppliers;
