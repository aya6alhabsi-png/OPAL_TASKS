-- task 1
select * from ticket;


-- task 2
select ticket_number as ticket_no
from ticket
order by ticket_number asc;


-- task 3
select *
from ticket
where status = 'Open';


-- task 4
select *
from ticket
where status = 'Open'
and (priority = 'High' or priority = 'Critical');


-- task 5
select *
from ticket
where asset_id is null;


-- task 6
select *
from ticket
where ticket_number like 'INC%';


-- task 7
select *
from asset
where asset_tag like '%02';


-- task 8
select *
from [user]
where first_name like '%a%';


-- task 9
select *
from asset
where status = 'Active'
and assigned_to is null;


-- task 10
select sla_id, ticket_id, target_response_min,
       target_resolution_min, breached
from ticket_sla
where breached = 1;


-- task 11
select top 2 *
from ticket
order by ticket_id desc;


-- task 12
select top 1 *
from ticket_sla
where target_response_min is not null
order by target_response_min asc;
