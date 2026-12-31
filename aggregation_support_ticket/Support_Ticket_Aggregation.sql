-- Task 1
select count(*) as ticket_count
from ticket;

-- Task 2
select count(*) as ticket_count
from ticket
where status = 'Open';

-- Task 3
select count(distinct requester_id) as requester_count
from ticket;

-- Task 4
select category_id, count(*) as ticket_count
from ticket
group by category_id
order by ticket_count, category_id;

-- Task 5
select min(tag_id) as min_tag_id,
       max(tag_id) as max_tag_id
from ticket_tag;

-- Task 6
select ticket_id
from ticket_tag
group by ticket_id
having count(*) > 1
order by ticket_id;

-- Task 7
select category_id, count(*) as ticket_count
from ticket
where status = 'Open'
group by category_id
order by category_id;

-- Task 8
select category_id
from ticket
group by category_id
having count(*) > 1
order by category_id;

-- Task 9
select category_id, count(*) as ticket_count
from ticket
group by category_id
order by ticket_count desc, category_id;

-- Task 10 - Part A
select c.category_id, t.ticket_id, t.status
from ticket_category c
left join ticket t on c.category_id = t.category_id
where t.status = 'Open'
order by c.category_id, t.ticket_id;

-- Task 10 - Part B
select c.category_id, t.ticket_id, t.status
from ticket_category c
left join ticket t on c.category_id = t.category_id
and t.status = 'Open'
order by c.category_id, t.ticket_id;

-- Task 11
select top 2 category_id, count(*) as ticket_count
from ticket
group by category_id
order by ticket_count desc, category_id;

-- Task 12
select c.category_id, count(*) as ticket_count
from ticket_category c
join ticket t on t.category_id = c.category_id
group by c.category_id
having count(*) > 1
order by c.category_id;
