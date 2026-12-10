
select  * from employee;

select name , salary,
CASE
    when salary >= 50000 then 'High'
    when salary >= 40000 then 'Low'
    else 'low'
end as salary_category
from employee;