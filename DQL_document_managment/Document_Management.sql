-- task 1
select * from [user];


-- task 2
select folder_name as folder_name
from folder
order by folder_name asc;


-- task 3
select *
from folder
where parent_folder_id is null;


-- task 4
select *
from folder
where department_id = 1;


-- task 5
select *
from document
where created_by = 2
order by title asc;


-- task 6
select *
from document
where current_version_no > 0;


-- task 7
select *
from document
where title like 'A%';


-- task 8
select *
from document
where title like '%o%';


-- task 9
select *
from [user]
where first_name like '%n';


-- task 10
select *
from document_share
where permission_level = 'READ'
order by document_id asc;


-- task 11
select top 2 *
from document
order by current_version_no desc;


-- task 12
select top 1 *
from document_version
where document_id = 200
order by version_number desc;
