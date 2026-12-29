-- 1. role

insert into role (role_name)
values
    ('Admin'),
    ('Manager'),
    ('Viewer');

select * from role;


-- 2. department

insert into department (department_name)
values
    ('Finance'),
    ('IT');

select * from department;


-- 3. user

insert into [user]
(role_id, department_id, first_name, last_name, email, password_hash)
values
    (1, 2, 'Ana', 'Ali', 'ana@example.com', 'demo_hash_1'),
    (2, 1, 'Ben', 'Smith', 'ben@example.com', 'demo_hash_2'),
    (3, 1, 'Cara', 'Jones', 'cara@example.com', 'demo_hash_3');

select * from [user];


-- 4. user_group

set identity_insert user_group on;

insert into user_group (group_id, group_name, department_id)
values
    (10, 'Finance', 1),
    (11, 'Auditors', 1);

set identity_insert user_group off;

select * from user_group;


-- 5. group_member

insert into group_member (group_id, user_id, group_role)
values
    (10, 2, 'Lead'),
    (11, 3, 'Member');

select * from group_member;


-- 6. folder

set identity_insert folder on;

insert into folder
(folder_id, department_id, parent_folder_id, created_by, folder_name, folder_path)
values
    (100, 1, null, 2, 'Reports', '/Reports'),
    (102, 2, null, 1, 'Policies', '/Policies');

insert into folder
(folder_id, department_id, parent_folder_id, created_by, folder_name, folder_path)
values
    (101, 1, 100, 2, '2026', '/Reports/2026');

set identity_insert folder off;

select * from folder;


-- 7. document

set identity_insert document on;

insert into document
(document_id, folder_id, created_by, title, current_version_no)
values
    (200, 101, 2, 'Annual Report', 2),
    (201, 102, 1, 'IT Policy', 1);

set identity_insert document off;

select * from document;


-- 8. document_version

set identity_insert document_version on;

insert into document_version
(version_id, document_id, uploaded_by, version_number,
 file_name, file_path, file_type, file_size_bytes, checksum)
values
    (300, 200, 2, 1, 'report_v1.pdf', '/Reports/2026/report_v1.pdf', 'pdf', 1000, 'abc'),
    (301, 200, 2, 2, 'report_v2.pdf', '/Reports/2026/report_v2.pdf', 'pdf', 1200, 'def');

set identity_insert document_version off;


insert into document_version
(document_id, uploaded_by, version_number,
 file_name, file_path, file_type, file_size_bytes, checksum)
values
(201, 1, 1, 'policy_v1.pdf', '/Policies/policy_v1.pdf', 'pdf', 1000, 'ghi');

select * from document_version;


-- 9. document_share

insert into document_share
(document_id, user_id, permission_level, shared_by)
values
    (200, 3, 'READ', 2),
    (201, 2, 'WRITE', 1);

select * from document_share;


-- 10. document_lock

set identity_insert document_lock on;

insert into document_lock
(lock_id, document_id, locked_by, expires_at)
values (400, 201, 2, null);

set identity_insert document_lock off;

select * from document_lock;


-- task 1: insert department, user, group and group member

insert into department (department_name)
values ('HR');

insert into [user]
(role_id, department_id, first_name, last_name, email, password_hash)
values
(2, 3, 'Omar', 'Ali', 'omar@example.com', 'demo_hash_4');

insert into user_group (group_name, department_id)
values ('HR Team', 3);

insert into group_member (group_id, user_id, group_role)
values (12, 4, 'Member');

select * from department;
select * from [user];
select * from user_group;
select * from group_member;


-- task 2: insert root folder and child folder

insert into folder
(department_id, parent_folder_id, created_by, folder_name, folder_path)
values
(3, null, 4, 'HR Documents', '/HR Documents');

select * from folder;

insert into folder
(department_id, parent_folder_id, created_by, folder_name, folder_path)
values
(3, 103, 4, 'Employee Records', '/HR Documents/Employee Records');

select * from folder
where department_id = 3;


-- task 3: insert a document into the child folder

insert into document
(folder_id, created_by, title, current_version_no)
values
(104, 4, 'Employee Handbook', 0);

select * from document
where folder_id = 104;


-- task 4: insert two document versions

insert into document_version
(document_id, uploaded_by, version_number,
 file_name, file_path, file_type, file_size_bytes, checksum)
values
    (202, 4, 1, 'handbook_v1.pdf', '/HR Documents/Employee Records/handbook_v1.pdf', 'pdf', 1000, 'jkl'),
    (202, 4, 2, 'handbook_v2.pdf', '/HR Documents/Employee Records/handbook_v2.pdf', 'pdf', 1200, 'mno');

-- business rule 6: the current version must match the latest version.
update document
set current_version_no = 2
where document_id = 202;

select * from document_version
where document_id = 202;

select document_id, title, current_version_no
from document
where document_id = 202;


-- task 5: insert shares for two users

insert into document_share
(document_id, user_id, permission_level, shared_by)
values
    (202, 2, 'WRITE', 4),
    (202, 3, 'READ', 4);

select * from document_share
where document_id = 202;


-- task 6: insert a document lock

insert into document_lock
(document_id, locked_by, expires_at)
values
(202, 4, null);

select * from document_lock
where document_id = 202;


-- task 7: select folder hierarchy using a self join

select f.folder_id, f.folder_name,
       p.folder_name as parent_folder,
       f.folder_path
from folder f
left join folder p on f.parent_folder_id = p.folder_id
order by f.folder_id;


-- task 8: select documents with folder name and version count

select d.document_id, d.title, f.folder_name,
       count(v.version_id) as version_count
from document d
inner join folder f on d.folder_id = f.folder_id
left join document_version v on d.document_id = v.document_id
group by d.document_id, d.title, f.folder_name
order by d.document_id;


-- task 9: select latest version for each document using a subquery

select d.document_id, d.title, v.version_number, v.file_name
from document d
inner join document_version v on d.document_id = v.document_id
where v.version_number = (
    select max(v2.version_number)
    from document_version v2
    where v2.document_id = d.document_id
)
order by d.document_id;


-- task 10: select shared documents for a specific user

select d.document_id, d.title, u.first_name,
       s.permission_level
from document_share s
inner join document d on s.document_id = d.document_id
inner join [user] u on s.user_id = u.user_id
where s.user_id = 3
  and s.is_active = 1
  and (s.expires_at is null or s.expires_at > current_timestamp)
order by d.document_id;


-- task 11: select locked documents and lock owner

select d.document_id, d.title,
       u.first_name as lock_owner,
       l.locked_at, l.expires_at
from document_lock l
inner join document d on l.document_id = d.document_id
inner join [user] u on l.locked_by = u.user_id
where l.expires_at is null
   or l.expires_at > current_timestamp
order by d.document_id;


-- task 12: transactions

--transaction (commit)

begin try
    begin transaction;

    insert into document
    (folder_id, created_by, title, current_version_no)
    values
    (104, 4, 'Leave Policy', 1);

    insert into document_version
    (document_id, uploaded_by, version_number,
     file_name, file_path, file_type, file_size_bytes, checksum)
    values
    (203, 4, 1, 'leave_v1.pdf', '/HR Documents/Employee Records/leave_v1.pdf', 'pdf', 1000, 'pqr');

    insert into document_share
    (document_id, user_id, permission_level, shared_by)
    values
    (203, 3, 'READ', 4);

    commit;
end try
begin catch
    if @@trancount > 0
        rollback;

    select error_message() as error_message;
end catch;

select * from document where document_id = 203;
select * from document_version where document_id = 203;
select * from document_share where document_id = 203;


--transaction (rollback)


begin try
    begin transaction;

    insert into document_version
    (document_id, uploaded_by, version_number,
     file_name, file_path, file_type, file_size_bytes, checksum)
    values
    (203, 4, 1, 'leave_duplicate.pdf', '/HR Documents/Employee Records/leave_duplicate.pdf', 'pdf', 1000, 'stu');

    commit;
end try
begin catch
    if @@trancount > 0
        rollback;

    select error_message() as error_message;
end catch;

select * from document_version
where document_id = 203;

