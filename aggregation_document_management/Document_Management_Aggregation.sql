-- Task 1
select count(*) as document_count
from document;

-- Task 2
select count(*) as document_count
from document
where current_version_no > 0;

-- Task 3
select count(distinct created_by) as creator_count
from document;

-- Task 4
select folder_id, count(*) as document_count
from document
group by folder_id
order by document_count, folder_id;

-- Task 5 - Part A
select min(current_version_no) as min_version,
       max(current_version_no) as max_version
from document;

-- Task 5 - Part B
select avg(cast(version_number as decimal(10,2))) as average_version
from document_version;

-- Task 5 - Part C
select document_id,
       avg(cast(version_number as decimal(10,2))) as average_version
from document_version
group by document_id
order by document_id;

-- Task 6
select document_id
from document_version
group by document_id
having avg(cast(version_number as decimal(10,2))) > 1
order by document_id;

-- Task 7
select document_id, count(*) as version_count
from document_version
where version_number >= 2
group by document_id
order by document_id;

-- Task 8
select document_id
from document_version
group by document_id
having count(*) > 1
order by document_id;

-- Task 9
select folder_id, count(*) as document_count
from document
group by folder_id
order by document_count desc, folder_id;

-- Task 10 - Part A
select f.folder_id, d.title
from folder f
left join document d on f.folder_id = d.folder_id
where d.title like 'A%'
order by f.folder_id;

-- Task 10 - Part B
select f.folder_id, d.title
from folder f
left join document d on f.folder_id = d.folder_id
and d.title like 'A%'
order by f.folder_id;

-- Task 11
select top 2 folder_id, count(*) as document_count
from document
group by folder_id
order by document_count desc, folder_id;

-- Task 12
select d.folder_id, count(*) as document_count
from document d
group by d.folder_id
having count(*) > 0
order by d.folder_id;
