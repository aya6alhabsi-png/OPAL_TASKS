-- task 1
select t.ticket_number, c.category_name
from ticket t
inner join ticket_category c on t.category_id = c.category_id
order by t.ticket_id;


-- task 2
select t.ticket_number, u.email as agent_email, a.responsibility
from ticket t
inner join ticket_assignment a on t.ticket_id = a.ticket_id
inner join [user] u on a.agent_id = u.user_id
order by t.ticket_id, u.user_id;


-- task 3
select c.category_name, t.ticket_number
from ticket_category c
left join ticket t on c.category_id = t.category_id
order by c.category_id, t.ticket_id;


-- task 4
select c.category_name
from ticket_category c
left join ticket t on c.category_id = t.category_id
where t.ticket_id is null
order by c.category_id;


-- task 5
select g.tag_name, tt.ticket_id
from ticket_tag tt
right join tag g on tt.tag_id = g.tag_id
order by g.tag_id, tt.ticket_id;


-- task 6
select c.category_name, t.ticket_number
from ticket_category c
full outer join ticket t on c.category_id = t.category_id
order by c.category_id, t.ticket_id;


-- task 7
select g.tag_name, r.role_name
from tag g
cross join role r
order by g.tag_id, r.role_id;


-- task 8
select c.category_name as child_category,
       p.category_name as parent_category
from ticket_category c
inner join ticket_category p
on c.parent_category_id = p.category_id
order by c.category_id;


-- task 9
select t.ticket_number, g.tag_name
from ticket_tag tt
inner join ticket t on tt.ticket_id = t.ticket_id
inner join tag g on tt.tag_id = g.tag_id
order by t.ticket_id, g.tag_id;


-- task 10
select t.ticket_number, u.email as customer_email,
       cp.company_name, c.category_name
from ticket t
inner join [user] u on t.requester_id = u.user_id
inner join customer_profile cp on u.user_id = cp.user_id
inner join ticket_category c on t.category_id = c.category_id
order by t.ticket_id;


-- task 11
select m.message_id, t.ticket_number,
       u.email as author_email, a.file_name
from ticket_message m
inner join ticket t on m.ticket_id = t.ticket_id
inner join [user] u on m.author_id = u.user_id
left join ticket_attachment a on m.message_id = a.message_id
order by m.message_id, a.attachment_id;


-- task 12
select t.ticket_number, m.message_body as public_message
from ticket t
left join ticket_message m on t.ticket_id = m.ticket_id
and m.is_internal = 0
order by t.ticket_id, m.message_id;
