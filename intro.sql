-- You are commenting

-- Querying our database means describe what we want

------------------- SELECT ---------------------
-- The SELECT statement, starts all queries
-- The FROM statement, describes what table we are searching
-- Semi-colon ends the query

-- get all users
SELECT * FROM users;

-- specifying columns to select
-- when selecting multiple columns separate columns with ','
SELECT username, created_at FROM users;

-- select just the captions from posts
SELECT caption FROM posts;

-- ----------------- THE WHERE CLAUSE ---------------

-- Where serves as a filter

-- Find the user with id 1
SELECT *
FROM users
WHERE id = 1;

-- Find the post with id 33
SELECT *
FROM posts
WHERE id = 33;

-------------- Comparison Operators --------------

-- Greater than: >
-- Greater than or equal: >=
-- Less than: <
-- Less than or equal: <=
-- Equal to: = (Literal equal)
-- Not equal: !=


-- Find all posts captions with location coords above 40
SELECT caption, location FROM posts
WHERE location > 40;

-- BETWEEN allows us to set a range for our values to fall between
-- BETWEEN is inclusive meaning the number that defines the range will be included in the query
SELECT caption, location FROM posts
WHERE location BETWEEN 35 AND 38;

-- This range is exclusive range meaning the numbers defined are not included
SELECT caption, location FROM posts
WHERE location > 35 AND location < 38;

----------------- Date Comparison -----------------

-- try to make a habit of using single quotes strings

SELECT username FROM users
WHERE created_at BETWEEN '2023-01-01' AND '2023-01-31';

-- find all user's created in the last week of April 2023
SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-04-23' AND '2023-04-30';

-- find all users created before 2023
SELECT username, created_at FROM users
WHERE created_at < '2023-01-01';

-- Find all users who's name starts with m or after m in alphabet

SELECT username from users
WHERE username >= 'm';

-- NULL handling (need to check IS or IS NOT NULL)

SELECT * FROM posts
WHERE location IS NOT NULL;


-- ------------- Pattern Matching ---------------

-- %: Any char, and any amount of characters (ex: 'A%', Says start with 'A' and any characters can follow)
-- _: Any char, a single item (ex: 'A_', says starts with a and any single letter after)


-- Find users with usernames that start with 'a'
SELECT * FROM users
WHERE username LIKE 'a%';

-- FInd all users with a username that end in 'son'
SELECT * FROM users
WHERE username LIKE '%son';

-- Find a post with a caption that has 'coffee' anywhere in that caption

SELECT * FROM posts
WHERE caption LIKE '%coffee%';

-- Find all usernames that are 12 letters and ends with s

SELECT * FROM users
WHERE username LIKE '___________s'; 


SELECT * FROM users
WHERE username LIKE 'b___j%'; 

-- Find all the usernames where the first name is a four character name and starts with e

SELECT * FROM users
WHERE username LIKE 'e___%';

---------------- Escaping wildcard char --------------

-- \ in front of a wildcard, removes its powers, and selects for the literal character
-- '90\%' pattern is 90%

SELECT caption from posts
WHERE caption like '%|_%' ESCAPE '|';

-- find users who's last name starts with 'd'
SELECT username FROM users
WHERE username LIKE '%\_d%' ESCAPE '\';

--------------- ORDER BY ---------------
-- Defaults to alphabetical order

-- Can use DESC, to sort in reverse order

SELECT * FROM users
ORDER BY username DESC;