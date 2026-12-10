select e.name AS Name , d.department_name AS Department
from employee e
left join department d
on e.department = d.department_name; 
