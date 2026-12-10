select * from employee;
select * from department;

select e.name AS Name , e.salary AS Salary , d.department_name AS Department
from employee e 
join department d
on e.department = d.department_name
where e.salary >= 60000;