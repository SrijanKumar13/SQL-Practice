select * from project;
select * from employee_project;

select p.project_name AS Project_Name , count(ep.employee_id) AS EmployeeCount
from project p
join employee_project ep
on p.project_id = ep.project_id
group by p.project_id , p.project_name;