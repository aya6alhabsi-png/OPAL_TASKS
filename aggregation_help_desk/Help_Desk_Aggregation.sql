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
select team_id, count(*) as ticket_count
from ticket
group by team_id
order by ticket_count, team_id;

-- Task 5
select min(target_response_min) as min_response,
       max(target_response_min) as max_response
from ticket_sla;

-- Task 6
select ticket_id
from ticket_assignment
group by ticket_id
having count(*) > 1
order by ticket_id;

-- Task 7
select team_id, count(*) as ticket_count
from ticket
where priority in ('High', 'Critical')
group by team_id
order by team_id;

-- Task 8
select team_id
from ticket
group by team_id
having count(*) > 1
order by team_id;

-- Task 9
select team_id, count(*) as ticket_count
from ticket
group by team_id
order by ticket_count desc, team_id;

-- Task 10 - Part A
select tm.team_id, t.ticket_id, t.status
from team tm
left join ticket t on tm.team_id = t.team_id
where t.status = 'Open'
order by tm.team_id, t.ticket_id;

-- Task 10 - Part B
select tm.team_id, t.ticket_id, t.status
from team tm
left join ticket t on tm.team_id = t.team_id
and t.status = 'Open'
order by tm.team_id, t.ticket_id;

-- Task 11
select top 2 team_id, count(*) as ticket_count
from ticket
group by team_id
order by ticket_count desc, team_id;

-- Task 12
select t.team_id, count(*) as ticket_count
from ticket t
group by t.team_id
having count(*) > 1
order by t.team_id;
