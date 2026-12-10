select e.name AS Name , count(ep.project_id) AS ProjectCount
from employee e
join employee_project ep
on e.id = ep.employee_id
group by e.id , e.name
having count(ep.project_id) > 1;