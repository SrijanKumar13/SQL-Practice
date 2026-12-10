select d.department_name AS Department , e.name AS name
from department d
left join employee e 
on d.department_name = e.department
Where e.name is not NULL;