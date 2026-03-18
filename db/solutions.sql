# Challenge 1
select a.au_id as author_id,
       a.au_lname as last_name,
       a.au_fname as first_name,
       t.title,
       p.pub_name as publisher
from authors a
    join titleauthor ta on a.au_id = ta.au_id
    join titles t on ta.title_id = t.title_id
    join publishers p on t.pub_id = p.pub_id;

# Challenge 2
select a.au_id as author_id,
       a.au_lname as last_name,
       a.au_fname as first_name,
       p.pub_name as publisher,
       count(t.title_id) as title_count
from authors a
    join titleauthor ta on a.au_id = ta.au_id
    join titles t on ta.title_id = t.title_id
    join publishers p on t.pub_id = p.pub_id
group by a.au_id, a.au_lname, a.au_fname, p.pub_name;

# Challenge 3
select a.au_id as author_id,
       a.au_lname as last_name,
       a.au_fname as first_name,
       sum(s.qty) as total
from authors a
    join titleauthor ta on a.au_id = ta.au_id
    join titles t on ta.title_id = t.title_id
    join sales s on t.title_id = s.title_id
group by a.au_id, a.au_lname, a.au_fname
order by total desc limit 3;

# Challenge 4
select a.au_id as author_id,
       a.au_lname as last_name,
       a.au_fname as first_name,
       coalesce(sum(s.qty), 0) as total
from authors a
    left join titleauthor ta on a.au_id = ta.au_id
    left join titles t on ta.title_id = t.title_id
    left join sales s on t.title_id = s.title_id
group by a.au_id, a.au_lname, a.au_fname
order by total desc;