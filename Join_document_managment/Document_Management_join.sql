-- task 1
select d.title as document_title,
       f.folder_name
from document d
inner join folder f
on d.folder_id = f.folder_id
order by d.title;


-- task 2
select d.title as document_title,
       f.folder_name,
       dep.department_name
from document d
inner join folder f
on d.folder_id = f.folder_id
inner join department dep
on f.department_id = dep.department_id
order by d.title;


-- task 3
select f.folder_name,
       d.title as document_title
from folder f
left join document d
on f.folder_id = d.folder_id
order by f.folder_name;


-- task 4
select f.folder_name
from folder f
left join document d
on f.folder_id = d.folder_id
where d.document_id is null
order by f.folder_name;


-- task 5
select u.email,
       ds.permission_level
from document_share ds
right join [user] u
on ds.user_id = u.user_id
order by u.email;


-- task 6
select f.folder_name,
       d.title as document_title
from folder f
full outer join document d
on f.folder_id = d.folder_id
order by f.folder_name, d.title;


-- task 7
select r.role_name,
       d.department_name
from role r
cross join department d
order by r.role_name, d.department_name;


-- task 8
select c.folder_name as child_folder,
       p.folder_name as parent_folder
from folder c
inner join folder p
on c.parent_folder_id = p.folder_id
order by c.folder_name;


-- task 9
select ug.group_name,
       u.email as member_email,
       gm.group_role
from group_member gm
inner join user_group ug
on gm.group_id = ug.group_id
inner join [user] u
on gm.user_id = u.user_id
order by ug.group_name, u.email;


-- task 10
select d.title as document_title,
       dv.version_number,
       u.email as uploader_email,
       dep.department_name as uploader_department
from document_version dv
inner join document d
on dv.document_id = d.document_id
inner join [user] u
on dv.uploaded_by = u.user_id
inner join department dep
on u.department_id = dep.department_id
order by d.title, dv.version_number;


-- task 11
select d.title as document_title,
       su.email as share_recipient_email,
       lu.email as lock_holder_email
from document d
left join document_share ds
on d.document_id = ds.document_id
left join [user] su
on ds.user_id = su.user_id
left join document_lock dl
on d.document_id = dl.document_id
left join [user] lu
on dl.locked_by = lu.user_id
order by d.title, su.email;


-- task 12
select d.title as document_title,
       u.email as share_recipient_email,
       ds.permission_level
from document d
left join document_share ds
on d.document_id = ds.document_id
and ds.is_active = 1
left join [user] u
on ds.user_id = u.user_id
order by d.title, u.email;
