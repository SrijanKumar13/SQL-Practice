select * from department;
select * from project;

select department_name AS DeptName , project_name AS Project
from department d 
left join project p
on d.department_id = p.department_id;