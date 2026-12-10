select * from employee;

select d.department_name As Department , count(e.id) AS EmployeeCount
from department d 
join employee e 
on d.department_name = e.department
group by d.department_name
having count(e.id) > 1;