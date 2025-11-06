-- Challenge 1

SELECT au.au_id AS AUTHOR_ID, au.au_lname AS LAST_NAME,
    au.au_fname AS FIRST_NAME, ti.title AS TITLE,
    pu.pub_name AS PUBLISHER
FROM authors au
JOIN titleauthor ta ON au.au_id=ta.au_id
LEFT JOIN titles ti ON ti.title_id = ta.title_id
LEFT JOIN publishers pu ON pu.pub_id = ti.pub_id;

-- Challenge 2

SELECT 
	au.au_id AS AUTHOR_ID,
    au.au_lname AS LAST_NAME,
    au.au_fname AS FIRST_NAME,
    pu.pub_name AS PUBLISHER,
    count(ti.title) AS TITLE_COUNT
FROM authors au
JOIN titleauthor ta ON au.au_id=ta.au_id
LEFT JOIN titles ti ON ti.title_id = ta.title_id
LEFT JOIN publishers pu ON pu.pub_id = ti.pub_id
GROUP BY au.au_id, pu.pub_name
ORDER BY au.au_id DESC, pu.pub_name DESC;

-- Challenge 3
SELECT 
	au.au_id AS AUTHOR_ID,
    au.au_lname AS LAST_NAME,
    au.au_fname AS FIRST_NAME,
    count(sa.title_id) AS TOTAL
FROM authors au
JOIN titleauthor ta ON au.au_id=ta.au_id
LEFT JOIN titles ti ON ti.title_id = ta.title_id
LEFT JOIN sales sa ON ti.title_id = sa.title_id
GROUP BY au.au_id
ORDER BY TOTAL desc
LIMIT 3;

-- Challenge 4
SELECT 
	au.au_id AS AUTHOR_ID,
    au.au_lname AS LAST_NAME,
    au.au_fname AS FIRST_NAME,
    count(sa.title_id) AS TOTAL
FROM authors au
LEFT JOIN titleauthor ta ON au.au_id=ta.au_id
LEFT JOIN titles ti ON ti.title_id = ta.title_id
LEFT JOIN sales sa ON ti.title_id = sa.title_id
GROUP BY au.au_id
ORDER BY TOTAL desc;