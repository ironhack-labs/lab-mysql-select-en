-- Challenge 1 - Who Have Published What At Where?

SELECT
    a.au_id AS AUTHOR_ID,
    a.au_lname AS LAST_NAME,
    a.au_fname AS FIRST_NAME,
    t.title AS TITLE,
    p.pub_name AS PUBLISHER
FROM
    authors a
JOIN
    titleauthor at ON a.au_id = at.au_id
JOIN
    titles t ON at.title_id = t.title_id
JOIN publishers p ON t.pub_id = p.pub_id;

-- Challenge 2 - Who Have Published How Many At Where?

SELECT
    a.au_id AS AUTHOR_ID,
    a.au_lname AS LAST_NAME,
    a.au_fname AS FIRST_NAME,
    p.pub_name AS PUBLISHER,
	COUNT(t.title_id) AS TITLE_COUNT

FROM
    authors a
JOIN
    titleauthor at ON a.au_id = at.au_id
JOIN
    titles t ON at.title_id = t.title_id
JOIN publishers p ON t.pub_id = p.pub_id
GROUP BY
    a.au_id, a.au_lname, a.au_fname, p.pub_name;


-- Challenge 3 - Best Selling Authors

SELECT
    a.au_id AS AUTHOR_ID,
    a.au_lname AS LAST_NAME,
    a.au_fname AS FIRST_NAME,
	COUNT(t.title_id) AS TOTAL

FROM
    authors a
JOIN
    titleauthor at ON a.au_id = at.au_id
JOIN
    titles t ON at.title_id = t.title_id
GROUP BY
    a.au_id, a.au_lname, a.au_fname
Order by TOTAL DESC
LIMIT 3;


-- Challenge 4 - Best Selling Authors Ranking
SELECT
    a.au_id AS AUTHOR_ID,
    a.au_lname AS LAST_NAME,
    a.au_fname AS FIRST_NAME,
	COALESCE(COUNT(t.title_id), 0) AS TOTAL


FROM
    authors a
JOIN
    titleauthor at ON a.au_id = at.au_id
JOIN
    titles t ON at.title_id = t.title_id
GROUP BY
    a.au_id, a.au_lname, a.au_fname
Order by TOTAL DESC;
