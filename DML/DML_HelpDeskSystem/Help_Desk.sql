-- 1. role
insert into role (role_name)
values
    ('Admin'),
    ('Manager'),
    ('Technician'),
    ('Requester');

select * from role;

-- 2. department
insert into department (department_name)
values
    ('IT'),
    ('Finance'),
    ('HR');

select * from department;

-- 3. user
insert into [user]
(role_id, department_id, first_name, last_name, email, password_hash)
values
    (2, 1, 'Ana', 'Ali', 'ana@example.com', 'demo_hash_1'),
    (3, 1, 'Ben', 'Smith', 'ben@example.com', 'demo_hash_2'),
    (4, 2, 'Cara', 'Jones', 'cara@example.com', 'demo_hash_3');

select * from [user];

-- 4. team
set identity_insert team on;

insert into team (team_id, department_id, team_name)
values
    (10, 1, 'Network'),
    (11, 1, 'Applications');

set identity_insert team off;

select * from team;

-- 5. team_member
insert into team_member (team_id, user_id, team_role, joined_at)
values
    (10, 2, 'Lead', '2026-12-29'),
    (11, 1, 'Member', '2026-12-29');

select * from team_member;

-- 6. asset
set identity_insert asset on;

insert into asset (asset_id, asset_tag, asset_type, status, assigned_to)
values
    (200, 'LAP-01', 'Laptop', 'In use', 3),
    (201, 'MON-02', 'Monitor', 'Available', null);

set identity_insert asset off;

select * from asset;

-- 7. ticket
set identity_insert ticket on;

insert into ticket
(ticket_id, ticket_number, requester_id, team_id, asset_id,
 title, category, status, priority, closed_at)
values
    (300, 'INC-100', 3, 10, 200,
     'Laptop issue', 'Incident', 'Open', 'High', null),
    (301, 'REQ-101', 1, 11, null,
     'Application request', 'Request', 'Closed', 'Low', current_timestamp);

set identity_insert ticket off;

select * from ticket;

-- 8. ticket_sla
set identity_insert ticket_sla on;

insert into ticket_sla
(sla_id, ticket_id, target_response_min, target_resolution_min, breached)
values
    (400, 300, 60, 480, 0),
    (401, 301, 60, 480, 0);

set identity_insert ticket_sla off;

select * from ticket_sla;

-- 9. ticket_assignment
insert into ticket_assignment
(ticket_id, technician_id, assigned_by, responsibility)
values
    (300, 2, 1, 'Owner'),
    (301, 2, 1, 'Helper');

select * from ticket_assignment;

-- 10. ticket_comment
insert into ticket_comment
(ticket_id, user_id, content, is_internal)
values
    (300, 2, 'Checking the laptop issue', 1),
    (300, 3, 'The laptop is not working', 0);

select * from ticket_comment;


-- task 1: insert department, team, technician and team member

insert into department (department_name)
values ('Support');

insert into team (department_id, team_name)
values (4, 'Technical Support');

insert into [user]
(role_id, department_id, first_name, last_name, email, password_hash)
values
(3, 4, 'Omar', 'Ali', 'omar@example.com', 'demo_hash_4');

insert into team_member (team_id, user_id, team_role, joined_at)
values (12, 4, 'Member', '2026-12-29');

select * from department;
select * from team;
select * from [user];
select * from team_member;


-- task 2: insert an asset and a ticket that references it

insert into asset (asset_tag, asset_type, status, assigned_to)
values ('PRN-03', 'Printer', 'In use', 3);

insert into ticket
(ticket_number, requester_id, team_id, asset_id, title, category, priority, status)
values
('INC-102', 3, 12, 202, 'Printer issue', 'Incident', 'High', 'Open');

-- each ticket must have exactly one sla.
insert into ticket_sla
(ticket_id, target_response_min, target_resolution_min, breached)
values (302, 60, 480, 0);

select * from asset;
select * from ticket;
select * from ticket_sla;


-- task 3: insert a ticket without an asset and its sla

insert into ticket
(ticket_number, requester_id, team_id, asset_id, title, category, priority, status)
values
('REQ-103', 3, 12, null, 'Password reset', 'Request', 'Medium', 'Open');

insert into ticket_sla
(ticket_id, target_response_min, target_resolution_min, breached)
values (303, 60, 480, 0);

select * from ticket where ticket_id = 303;
select * from ticket_sla where ticket_id = 303;


-- task 4: insert two ticket assignments for one ticket

insert into ticket_assignment
(ticket_id, technician_id, assigned_by, responsibility)
values
    (302, 2, 1, 'Owner'),
    (302, 4, 1, 'Helper');

select * from ticket_assignment
where ticket_id = 302;


-- task 5: insert an internal and a public ticket comment

insert into ticket_comment
(ticket_id, user_id, content, is_internal)
values
    (302, 2, 'Checking the printer connection', 1),
    (302, 3, 'The printer is not working', 0);

select * from ticket_comment
where ticket_id = 302;


-- task 6: select open high-priority tickets

select t.ticket_id, t.ticket_number, u.first_name as requester_name,
       tm.team_name, t.status, t.priority
from ticket t
inner join [user] u on t.requester_id = u.user_id
inner join team tm on t.team_id = tm.team_id
where t.status = 'Open' and t.priority = 'High'
order by t.ticket_id;


-- task 7: select ticket ids and comment counts

select ticket_id, count(*) as comment_count
from ticket_comment
group by ticket_id
order by ticket_id;


-- task 8: select assets with no tickets

select a.asset_id, a.asset_tag, a.asset_type
from asset a
left join ticket t on a.asset_id = t.asset_id
where t.ticket_id is null
order by a.asset_id;


-- task 9: select technicians and their assigned ticket counts

select u.user_id, u.first_name as technician_name,
       count(ta.ticket_id) as assigned_ticket_count
from [user] u
left join ticket_assignment ta on u.user_id = ta.technician_id
where u.role_id in (
    select role_id
    from role
    where role_name = 'Technician'
)
group by u.user_id, u.first_name
order by assigned_ticket_count desc;


-- task 10: update ticket status and sla

update ticket
set status = 'In Progress'
where ticket_id = 300;

update ticket_sla
set first_response_at = current_timestamp
where ticket_id = 300;

select t.ticket_id, t.status, s.first_response_at
from ticket t
inner join ticket_sla s on t.ticket_id = s.ticket_id
where t.ticket_id = 300;


-- task 11: delete ticket 301 and its related records

delete from ticket_comment
where ticket_id = 301;

delete from ticket_assignment
where ticket_id = 301;

delete from ticket_sla
where ticket_id = 301;

delete from ticket
where ticket_id = 301;

select * from ticket_comment where ticket_id = 301;
select * from ticket_assignment where ticket_id = 301;
select * from ticket_sla where ticket_id = 301;
select * from ticket where ticket_id = 301;


-- task 12: transactions
-- transaction (commit)
begin try
    begin transaction;

    insert into ticket
    (ticket_number, requester_id, team_id, asset_id, title, category, priority, status)
    values
    ('REQ-104', 3, 12, null, 'Email issue', 'Request', 'Medium', 'Open');

    insert into ticket_sla
    (ticket_id, target_response_min, target_resolution_min, breached)
    values (304, 60, 480, 0);

    insert into ticket_assignment
    (ticket_id, technician_id, assigned_by, responsibility)
    values (304, 2, 1, 'Owner');

    commit;
end try
begin catch
    if @@trancount > 0
        rollback;
    select error_message() as errormessage;
end catch;

select * from ticket where ticket_id = 304;
select * from ticket_sla where ticket_id = 304;
select * from ticket_assignment where ticket_id = 304;

-- transaction (rollback)
begin try
    begin transaction;

    insert into ticket_assignment
    (ticket_id, technician_id, assigned_by, responsibility)
    values (304, 2, 1, 'Owner');

    commit;
end try
begin catch
    if @@trancount > 0
        rollback;
    select error_message() as errormessage;
end catch;

select * from ticket_assignment
where ticket_id = 304;

