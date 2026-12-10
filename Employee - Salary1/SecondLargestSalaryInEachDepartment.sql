Select department , name , salary
From (
Select department , name, salary , dense_rank() over (PARTITION by department order by salary desc) AS EMP_Rank
From Employee
) AS Ranked
where EMP_Rank = 2;