select * from employee;
select * from department;

select e.name AS Name , d.department_name AS DepartmentName
from employee e
inner join department d
on e.department = d.department_name;