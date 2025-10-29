-- # Task 1: Basic SELECT and WHERE
-- # Write a query to find all users whose usernames contain 'john'.

SELECT * FROM users
WHERE username LIKE '%john%';

-- # Task 2: Comparison Operators
-- # Find all users who joined the platform in February 2023.
SELECT username FROM users
WHERE created_at BETWEEN '2023-02-01' AND '2023-02-28';

-- # Task 3: Pattern Matching and ORDER BY
-- # Find all usernames that start with 'a' and sort them alphabetically.

SELECT * FROM users
WHERE username LIKE 'a%' 
ORDER BY username ASC;