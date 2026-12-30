-- task 1
select * from ticket;


-- task 2
select company_name as company_name
from customer_profile
order by company_name asc;


-- task 3
select *
from ticket
where status = 'OPEN';


-- task 4
select *
from ticket
where channel = 'EMAIL'
or channel = 'CHAT';


-- task 5
select *
from ticket_category
where parent_category_id is null;


-- task 6
select *
from ticket_message
where ticket_id = 100
order by created_at asc, message_id asc;


-- task 7
select *
from ticket_message
where is_internal = 1;


-- task 8
select *
from ticket_category
where category_name like 'L%';


-- task 9
select *
from customer_profile
where company_name like '%e%';


-- task 10
select *
from ticket_attachment
where file_name like '%.png';


-- task 11
select top 2 *
from ticket
order by ticket_number desc;


-- task 12
select top 3 *
from [user]
order by first_name asc;
