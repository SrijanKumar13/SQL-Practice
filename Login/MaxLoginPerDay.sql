select * from login;

SELECT user_id , Date(login_time) AS LoginDate,
       count(*) AS LoginCount
From Login
Group By user_id , date(login_time)
Having count(*) > 1;       