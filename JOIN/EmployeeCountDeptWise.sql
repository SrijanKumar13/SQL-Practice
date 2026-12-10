select * from employee;
select d.department_name AS Department , count(id) AS EmployeeCount
from department d
left join employee e
on d.department_name = e.department
group by d.department_name;