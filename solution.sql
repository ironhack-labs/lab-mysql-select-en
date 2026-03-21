--challange1
select
    a.au_id as author_id,
    a.au_lname as last_name,
    a.au_fname as first_name,
    t.title as title,
    p.pub_name
from authors a
         join titleauthor ta on a.au_id=ta.au_id
         join titles t on ta.title_id=t.title_id
         join publishers p on t.pub_id=p.pub_id
order by author_id ;

--challange2
select  a.au_id,
        a.au_lname,
        a.au_fname,
        p.pub_name,
        count(t.title_id) as title_count
from authors a
         join titleauthor ta on a.au_id=ta.au_id
         join titles t on ta.title_id=t.title_id
         join publishers p on t.pub_id=p.pub_id
group by  a.au_id, p.pub_id, p.pub_name
order by au_id desc;

--challange3
select
    a.au_id,
    a.au_lname,
    a.au_fname,
    sum(s.qty) as total
from authors a
         join titleauthor ta on a.au_id=ta.au_id
         join titles t on ta.title_id=t.title_id
         join sales s on t.title_id=s.title_id
group by a.au_id,a.au_fname
order by total desc
    limit 3;

--challange4
select
    a.au_id,
    a.au_lname,
    a.au_fname,
    coalesce(sum(s.qty),0)  as total
from authors a
         left join titleauthor ta on a.au_id=ta.au_id
         left join titles t on ta.title_id=t.title_id
         left join sales s on t.title_id=s.title_id
group by a.au_id,a.au_fname
order by  total desc;










