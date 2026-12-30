-- task 1
select tk.ticket_number, t.team_name
from ticket tk
inner join team t on tk.team_id = t.team_id
order by tk.ticket_id;


-- task 2
select tk.ticket_number, t.team_name, d.department_name
from ticket tk
inner join team t on tk.team_id = t.team_id
inner join department d on t.department_id = d.department_id
order by tk.ticket_id;


-- task 3
select t.team_name, tk.ticket_number
from team t
left join ticket tk on t.team_id = tk.team_id
order by t.team_id, tk.ticket_id;


-- task 4
select t.team_name
from team t
left join ticket tk on t.team_id = tk.team_id
where tk.ticket_id is null
order by t.team_id;


-- task 5
select u.email as user_email, a.ticket_id, a.responsibility
from ticket_assignment a
right join [user] u on a.technician_id = u.user_id
order by u.user_id, a.ticket_id;


-- task 6
select t.team_name, tk.ticket_number
from team t
full outer join ticket tk on t.team_id = tk.team_id
order by t.team_id, tk.ticket_id;


-- task 7
select t.team_name, r.role_name
from team t
cross join role r
order by t.team_id, r.role_id;


-- task 8
select u1.first_name as user1,
       u2.first_name as user2,
       u1.role_id
from [user] u1
inner join [user] u2
on u1.role_id = u2.role_id
and u1.user_id < u2.user_id
order by u1.user_id, u2.user_id;


-- task 9
select t.team_name, u.email as member_email, tm.team_role
from team_member tm
inner join team t on tm.team_id = t.team_id
inner join [user] u on tm.user_id = u.user_id
order by t.team_id, u.user_id;


-- task 10
select tk.ticket_number, t.team_name,
       u.email as technician_email,
       a.responsibility as assignment_role
from ticket tk
inner join team t on tk.team_id = t.team_id
inner join ticket_assignment a on tk.ticket_id = a.ticket_id
inner join [user] u on a.technician_id = u.user_id
order by tk.ticket_id, u.user_id;


-- task 11
select t.ticket_number, a.asset_tag, s.breached
from ticket t
left join asset a on t.asset_id = a.asset_id
left join ticket_sla s on t.ticket_id = s.ticket_id
order by t.ticket_id;


-- task 12
select t.ticket_number, c.content as internal_comment,
       u.email as author_email
from ticket t
left join ticket_comment c on t.ticket_id = c.ticket_id
and c.is_internal = 1
left join [user] u on c.user_id = u.user_id
order by t.ticket_id, c.comment_id;
