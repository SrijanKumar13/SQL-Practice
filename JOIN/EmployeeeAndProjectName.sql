select * from employee;
select * from project;
select * from employee_project;

 select e.name AS Name, p.project_name
 from employee e 
 Join employee_project ep
 on e.id = ep.employee_id
 join project p
 on p.project_id = ep.project_id;