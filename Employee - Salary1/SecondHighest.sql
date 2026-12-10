select * from Employee;

SELECT MAX(salary) AS Second_Highest
FROM Employee
where salary < ( select max(salary) from Employee);
