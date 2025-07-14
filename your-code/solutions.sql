use publications;

-- Challenge 1
select 
	a.au_id as AUTHOR_ID,
    a.au_lname as LAST_NAME,
    a.au_fname as FIRST_NAME,
    t.title as TITLE,
    p.pub_name as PUBLISHER
from authors a
join titleauthor ta on a.au_id=ta.au_id
left join titles t on t.title_id = ta.title_id
left join publishers p on p.pub_id = t.pub_id;

-- Challenge 2
select 
	a.au_id as AUTHOR_ID,
    a.au_lname as LAST_NAME,
    a.au_fname as FIRST_NAME,
    p.pub_name as PUBLISHER,
    count(t.title) as TITLE_COUNT
from authors a
join titleauthor ta on a.au_id=ta.au_id
left join titles t on t.title_id = ta.title_id
left join publishers p on p.pub_id = t.pub_id
group by a.au_id, p.pub_name
order by a.au_id desc, p.pub_name desc;

-- Challenge 3
select 
	a.au_id as AUTHOR_ID,
    a.au_lname as LAST_NAME,
    a.au_fname as FIRST_NAME,
    count(s.title_id) as TOTAL
from authors a
join titleauthor ta on a.au_id=ta.au_id
left join titles t on t.title_id = ta.title_id
left join sales s on t.title_id = s.title_id
group by a.au_id
order by TOTAL desc
limit 3;

-- Challenge 4
select 
	a.au_id as AUTHOR_ID,
    a.au_lname as LAST_NAME,
    a.au_fname as FIRST_NAME,
    count(s.title_id) as TOTAL
from authors a
left join titleauthor ta on a.au_id=ta.au_id
left join titles t on t.title_id = ta.title_id
left join sales s on t.title_id = s.title_id
group by a.au_id
order by TOTAL desc;
    