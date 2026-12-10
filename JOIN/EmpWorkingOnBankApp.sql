select * from project;
select * from employee_project;
select * from project;

select e.name AS Name , p.project_name
from employee e
join employee_project ep 
on e.id = employee_id
join project p
on ep.project_id = p.project_id
where p.project_name = 'Banking App';