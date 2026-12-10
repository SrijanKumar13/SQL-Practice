select d.department_name , e.name AS Name, e.salary AS MaxSalary
from department d
join employee e
on d.department_name = e.department
where e.salary = (
           select max(e2.salary)
           from employee e2
           where e2.department = e.department
           );