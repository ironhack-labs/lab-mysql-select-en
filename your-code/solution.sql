-- Challenge 1 - Who Have Published What At Where?
select a.au_id AS `AUTHOR ID`,
a.au_lname as `LAST NAME`,
a.au_fname as `FIRST NAME`,
t.title as `TITLE`,
p.pub_name `PUBLISHER` 
from authors a
join titleauthor ta on a.au_id = ta.au_id
join titles t on ta.title_id = t.title_id
join publishers p on t.pub_id = p.pub_id;

-- Challenge 2 - Who Have Published How Many At Where?
select a.au_id AS `AUTHOR ID`,
a.au_lname as `LAST NAME`,
a.au_fname as `FIRST NAME`,
p.pub_name `PUBLISHER`,
COUNT(*) AS `TITLE COUNT`
from authors a
join titleauthor ta on a.au_id = ta.au_id
join titles t on ta.title_id = t.title_id
join publishers p on t.pub_id = p.pub_id
group by  a.au_id, a.au_lname, a.au_fname,p.pub_name;

-- Challenge 3 - Best Selling Authors
select a.au_id AS `AUTHOR ID`,
a.au_lname as `LAST NAME`,
a.au_fname as `FIRST NAME`,
sum(s.qty) AS `TOTAL`
from authors a
join titleauthor ta on a.au_id = ta.au_id
join titles t on ta.title_id = t.title_id
join sales s on t.title_id = s.title_id
group by a.au_id,au_lname,au_fname
order by total desc limit 3;

-- Challenge 4 - Best Selling Authors Ranking
select a.au_id AS `AUTHOR ID`,
a.au_lname as `LAST NAME`,
a.au_fname as `FIRST NAME`,
sum(s.qty) AS `TOTAL`
from authors a
join titleauthor ta on a.au_id = ta.au_id
join titles t on ta.title_id = t.title_id
join sales s on t.title_id = s.title_id
group by a.au_id,au_lname,au_fname
order by total desc;