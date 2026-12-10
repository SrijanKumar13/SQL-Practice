select d.department_name AS Department , AVG(e.salary) AS AvgSalary
from department d
join employee e
on d.department_name = e.department
group by d.department_name
Having avg(e.salary) > 60000; 