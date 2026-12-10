select * from employee;

SELECT e.department , e.name , e.salary AS Highest_Salary
From Employee e
where e.salary= (
select max(e2.salary)
from Employee e2
where e2.department = e.department
);

-- SELECT department, MAX(salary) AS highest_salary
-- FROM Employee
-- GROUP BY department;