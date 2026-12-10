select * from employee;
select * from department;
select * from project;

select e.name AS Name , d.department_name AS Department , e.salary AS Salary
from employee e 
join department d 
on e.department = d.department_name
where e.salary > (
          select avg(e2.salary)
          from employee e2
          where e2.department= e.department
          );