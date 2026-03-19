-- Challenge 1

SELECT 
    a.au_id AS author_id,
    a.au_lname AS last_name,
    a.au_fname AS first_name,
    t.title,
    p.pub_name AS publisher
FROM authors a
JOIN titleauthor ta ON a.au_id = ta.au_id
JOIN titles t ON ta.title_id = t.title_id
JOIN publishers p ON t.pub_id = p.pub_id;


-- Challenge 2

SELECT 
    a.au_id AS author_id,
    a.au_lname AS last_name,
    a.au_fname AS first_name,
    p.pub_name AS publisher,
    COUNT(*) AS title_count
FROM authors a
JOIN titleauthor ta ON a.au_id = ta.au_id
JOIN titles t ON ta.title_id = t.title_id
JOIN publishers p ON t.pub_id = p.pub_id
GROUP BY 
    a.au_id, 
    a.au_lname, 
    a.au_fname, 
    p.pub_name;


-- Challenge 3

SELECT 
    a.au_id AS author_id,
    a.au_lname AS last_name,
    a.au_fname AS first_name,
    SUM(s.qty) AS total
FROM authors a
JOIN titleauthor ta ON a.au_id = ta.au_id
JOIN titles t ON ta.title_id = t.title_id
JOIN sales s ON t.title_id = s.title_id
GROUP BY 
    a.au_id, 
    a.au_lname, 
    a.au_fname
ORDER BY total DESC
LIMIT 3;


-- Challenge 4

SELECT 
    a.au_id AS author_id,
    a.au_lname AS last_name,
    a.au_fname AS first_name,
    COALESCE(SUM(s.qty), 0) AS total
FROM authors a
LEFT JOIN titleauthor ta ON a.au_id = ta.au_id
LEFT JOIN titles t ON ta.title_id = t.title_id
LEFT JOIN sales s ON t.title_id = s.title_id
GROUP BY 
    a.au_id, 
    a.au_lname, 
    a.au_fname
ORDER BY total DESC;