select id , name , salary
from ( select id , name , salary , dense_rank() over (order by salary desc) AS Emp_Sal
from employee
) AS Ranked_EMP
where Emp_Sal = 2;