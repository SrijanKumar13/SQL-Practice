select name , department , salary
from (
select e.name AS Name , d.department_name AS Department , e.salary AS Salary,
dense_rank() over (partition by d.department_id order by e.salary desc
) rnk
from employee e
join department d 
on e.department = d.department_name
) x
where rnk = 2;