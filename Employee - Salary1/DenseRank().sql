Select *
From (
select *, dense_rank() over (order by salary desc) AS SAL_RANK
From Employee
) AS ranked_employee
where SAL_RANK = 2 ;

