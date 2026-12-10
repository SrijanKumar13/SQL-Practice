use practice;
select * from Employee;

Select *
from Employee
where salary < (
select salary 
from Employee
where name = 'Rahul'
);