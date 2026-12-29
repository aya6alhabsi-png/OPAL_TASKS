-- 1. role
insert into role (role_name)
values
    ('Admin'),
    ('Agent'),
    ('Customer');

select * from role;

-- 2. user
insert into [user]
(role_id, first_name, last_name, email, password_hash)
values
    (2, 'Ana', 'Ali', 'ana@example.com', 'demo_hash_1'),
    (2, 'Ben', 'Smith', 'ben@example.com', 'demo_hash_2'),
    (3, 'Cara', 'Jones', 'cara@example.com', 'demo_hash_3'),
    (3, 'Dan', 'Brown', 'dan@example.com', 'demo_hash_4');

select * from [user];

-- 3. customer_profile
set identity_insert customer_profile on;

insert into customer_profile
(profile_id, user_id, company_name)
values
    (10, 3, 'Acme'),
    (11, 4, 'Globex');

set identity_insert customer_profile off;

select * from customer_profile;

-- 4. ticket_category
insert into ticket_category (category_name, parent_category_id)
values ('Billing', null);

insert into ticket_category (category_name, parent_category_id)
values ('Invoice', 1);

insert into ticket_category (category_name, parent_category_id)
values ('Technical', null);

select * from ticket_category;

-- 5. ticket
set identity_insert ticket on;

insert into ticket
(ticket_id, ticket_number, requester_id, category_id,
 subject, description, channel, status, closed_at)
values
    (100, 'T-100', 3, 2,
     'Invoice issue', 'Incorrect invoice amount', 'EMAIL', 'OPEN', null),
    (101, 'T-101', 4, 3,
     'Technical issue', 'Unable to access the system', 'WEB', 'CLOSED', current_timestamp);

set identity_insert ticket off;

select * from ticket;

-- 6. ticket_assignment
insert into ticket_assignment
(ticket_id, agent_id, assigned_by, responsibility)
values
    (100, 1, 1, 'Owner'),
    (101, 2, 2, 'Owner');

select * from ticket_assignment;

-- 7. tag
insert into tag (tag_name)
values
    ('urgent'),
    ('billing'),
    ('vip');

select * from tag;

-- 8. ticket_tag
insert into ticket_tag
(ticket_id, tag_id, tagged_by)
values
    (100, 1, 1),
    (100, 2, 1),
    (101, 3, 2);

select * from ticket_tag;

-- 9. ticket_message
insert into ticket_message
(ticket_id, author_id, message_body, is_internal)
values
    (100, 3, 'There is an issue with my invoice', 0),
    (100, 1, 'Checking the invoice details', 1);

select * from ticket_message;

-- 10. ticket_attachment
insert into ticket_attachment
(message_id, uploaded_by, file_name, file_path, file_type, file_size_bytes)
values
    (1, 3, 'invoice.pdf', '/attachments/invoice.pdf', 'pdf', 1200),
    (2, 1, 'notes.txt', '/attachments/notes.txt', 'txt', 500);

select * from ticket_attachment;


-- task 1: insert customer and profile
insert into [user]
(role_id, first_name, last_name, email, password_hash)
values
(3, 'Omar', 'Ali', 'omar@example.com', 'demo_hash_5');

select * from [user];

insert into customer_profile (user_id, company_name)
values (5, 'Tech Solutions');

select * from customer_profile
where user_id = 5;


-- task 2: insert parent and child category
insert into ticket_category
(category_name, parent_category_id)
values ('Account', null);

select * from ticket_category;

insert into ticket_category
(category_name, parent_category_id)
values ('Login', 4);

select * from ticket_category;


-- task 3: insert ticket
insert into ticket
(ticket_number, requester_id, category_id, subject,
 description, channel, priority, status)
values
('T-102', 5, 5, 'Login issue',
 'Unable to log in', 'WEB', 'HIGH', 'OPEN');

select * from ticket
where ticket_number = 'T-102';


-- task 4: insert ticket assignments
insert into ticket_assignment
(ticket_id, agent_id, assigned_by, responsibility)
values
    (102, 1, 1, 'Owner'),
    (102, 2, 1, 'Helper');

select * from ticket_assignment
where ticket_id = 102;


-- task 5: insert tag and ticket tag
insert into tag (tag_name)
values ('account');

select * from tag;

insert into ticket_tag
(ticket_id, tag_id, tagged_by)
values
    (100, 4, 1),
    (101, 4, 2);

select * from ticket_tag
where tag_id = 4;


-- task 6: insert public and internal messages
insert into ticket_message
(ticket_id, author_id, message_body, is_internal)
values
    (102, 5, 'I cannot log in to my account', 0),
    (102, 1, 'Checking the customer account', 1);

select * from ticket_message
where ticket_id = 102;


-- task 7: insert ticket attachment
insert into ticket_attachment
(message_id, uploaded_by, file_name, file_path, file_type, file_size_bytes)
values
(3, 5, 'login_error.png', '/attachments/login_error.png', 'png', 2048);

select * from ticket_attachment
where message_id = 3;


-- task 8: select tickets with agent count
select t.ticket_id, t.ticket_number,
       u.email as requester_email,
       c.category_name,
       count(a.agent_id) as agent_count
from ticket t
inner join [user] u on t.requester_id = u.user_id
inner join ticket_category c on t.category_id = c.category_id
left join ticket_assignment a on t.ticket_id = a.ticket_id
group by t.ticket_id, t.ticket_number, u.email, c.category_name
order by t.ticket_id;


-- task 9: select tickets with tag count
select t.ticket_id, t.ticket_number,
       count(tt.tag_id) as tag_count
from ticket t
left join ticket_tag tt on t.ticket_id = tt.ticket_id
group by t.ticket_id, t.ticket_number
order by t.ticket_id;


-- task 10: select ticket messages
select message_id, ticket_id, author_id,
       message_body, is_internal, created_at
from ticket_message
where ticket_id in (
    select ticket_id
    from ticket
    where ticket_number = 'T-102'
)
order by created_at asc, message_id asc;


-- task 11: update closed tickets
update ticket
set closed_at = current_timestamp
where status = 'CLOSED'
  and closed_at is null;

select @@rowcount as affected_rows;

select ticket_id, ticket_number, status, closed_at
from ticket
where status = 'CLOSED';


-- task 12: transactions

-- part a: commit
begin try
    begin transaction;

    insert into ticket
    (ticket_number, requester_id, category_id, subject,
     description, channel, status)
    values
    ('T-103', 5, 5, 'Password issue',
     'Unable to reset password', 'WEB', 'OPEN');

    insert into ticket_assignment
    (ticket_id, agent_id, assigned_by, responsibility)
    values (103, 1, 1, 'Owner');

    insert into tag (tag_name)
    values ('password');

    insert into ticket_tag
    (ticket_id, tag_id, tagged_by)
    values (103, 5, 1);

    commit;
end try
begin catch
    if @@trancount > 0
        rollback;

    select error_message() as error_message;
end catch;

select * from ticket where ticket_id = 103;
select * from ticket_assignment where ticket_id = 103;
select * from tag where tag_id = 5;
select * from ticket_tag where ticket_id = 103;


-- part b: rollback duplicate tag link
begin try
    begin transaction;

    insert into ticket_tag
    (ticket_id, tag_id, tagged_by)
    values (103, 5, 1);

    commit;
end try
begin catch
    if @@trancount > 0
        rollback;

    select error_message() as error_message;
end catch;

select * from ticket_tag
where ticket_id = 103;
