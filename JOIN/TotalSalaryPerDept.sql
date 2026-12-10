select * from department;
select * from employee;

select department_name AS Department , sum(e.salary) AS TotalSalary
from department d 
join employee e 
on d.department_name = e.department
group by department_name;