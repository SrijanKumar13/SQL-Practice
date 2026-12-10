Select e.*
from Employee e
where e.salary > ( 
select AVG(e2.salary)
from Employee e2
where e2.department = e.department );
