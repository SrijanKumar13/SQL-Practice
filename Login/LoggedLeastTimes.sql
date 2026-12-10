select * from login;
select user_id,
       count(*) AS login_count
from login
group by user_id
having count(*) = (
select min(login_count)
from(
select count(*) AS  login_count
from login
group by user_id
) x

);