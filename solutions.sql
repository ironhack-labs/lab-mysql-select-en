-- Challenge 1 --
SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    t.title AS 'TITLE',
    p.pub_name AS 'PUBLISHER'
FROM titleauthor ta
-- I will continue from here...

-- Challenge 2 --
SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    p.pub_name AS 'PUBLISHER',
    COUNT(*) AS 'TITLE COUNT'
FROM titleauthor ta
-- I will continue from here...

-- Challenge 3 --
SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    IFNULL(SUM(s.qty), 0) AS 'TOTAL'
FROM authors a
-- I will continue from here...
LIMIT 3;

-- Challenge 4 --
SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    IFNULL(SUM(s.qty), 0) AS 'TOTAL'
FROM authors a
-- I will continue from here...