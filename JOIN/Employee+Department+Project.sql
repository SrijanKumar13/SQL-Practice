select * from employee;
select * from department;
select * from project;

select name AS Name , department_name AS Department , project_name AS Project
from employee e 
join department d 
on e.department = d.department_name
join project p 
on d.department_id = p.department_id;
