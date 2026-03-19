-- Task 1

SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname as 'LAST NAME',
    a.au_fname as 'FIRST NAME',
    t.title AS 'TITLE',
    p.pub_name AS 'PUBLISHER'
FROM authors a
         join titleauthor ta on a.au_id = ta.au_id
         join  titles t on ta.title_id = t.title_id
         join publishers p on t.pub_id = p.pub_id;

-- Task 2

SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    p.pub_name AS 'PUBLISHER',
    COUNT(t.title) AS 'TITLE COUNT'
FROM authors a
         join titleauthor ta on a.au_id = ta.au_id
         join  titles t on ta.title_id = t.title_id
         join publishers p on t.pub_id = p.pub_id
GROUP BY a.au_id,a.au_lname,a.au_fname,p.pub_name;

-- Task 3

select
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    COUNT(t.title) AS 'TOTAL'
FROM authors a
         join titleauthor ta on a.au_id = ta.au_id
         join  titles t on ta.title_id = t.title_id
         join publishers p on t.pub_id = p.pub_id
GROUP BY a.au_id,a.au_lname,a.au_fname
ORDER BY
    TOTAL DESC
    LIMIT 3;

-- Task 4

SELECT
    a.au_id AS 'AUTHOR ID',
    a.au_lname AS 'LAST NAME',
    a.au_fname AS 'FIRST NAME',
    COALESCE(SUM(s.qty), 0) AS 'TOTAL'
FROM authors a
         LEFT JOIN titleauthor ta ON a.au_id = ta.au_id
         LEFT JOIN titles t ON ta.title_id = t.title_id
         LEFT JOIN sales s ON t.title_id = s.title_id
GROUP BY a.au_id, a.au_lname, a.au_fname
ORDER BY TOTAL DESC;