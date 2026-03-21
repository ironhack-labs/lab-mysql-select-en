--Challenge 1~Who Have Published What At Where?--

USE publications;
SELECT a.au_id AS "AUTHOR ID", a.au_lname AS "LAST NAME", a.au_fname AS "FIRST NAME", p.pub_name AS "PUBLISHER",t.title AS"TITLE"
FROM authors a INNER JOIN publishers p ON a.city=p.city 
INNER JOIN titles t ON p.pub_id=t.pub_id;


--Challenge 2~Who Have Published How Many At Where?--

SELECT a.au_id AS "AUTHOR ID", a.au_lname AS "LAST NAME", a.au_fname AS "FIRST NAME", p.pub_name AS "PUBLISHER",Count(t.title) AS" TITLE COUNT"
FROM authors a INNER JOIN publishers p ON a.city=p.city 
INNER JOIN titles t ON p.pub_id=t.pub_id
GROUP BY a.au_id,a.au_lname, a.au_fname,p.pub_name;



--Challenge 3~Best Selling Authors--

SELECT a.au_id AS "AUTHOR ID", a.au_lname AS "LAST NAME", a.au_fname AS "FIRST NAME", SUM(s.qty) AS "TOTAL"
FROM authors a INNER JOIN titleauthor ta ON a.au_id=ta.au_id
INNER JOIN sales s ON ta.title_id=s.title_id
GROUP BY a.au_id, a.au_lname, a.au_fname
ORDER BY TOTAL desc
LIMIT 3;


--Challenge 4~Best Selling Authors Ranking--

SELECT a.au_id AS "AUTHOR ID", a.au_lname AS "LAST NAME", a.au_fname AS "FIRST NAME", IFNULL(SUM(s.qty),0) AS "TOTAL"
FROM authors a LEFT JOIN titleauthor ta ON a.au_id=ta.au_id
LEFT JOIN sales s ON ta.title_id=s.title_id
GROUP BY a.au_id, a.au_lname, a.au_fname
ORDER BY TOTAL desc;

