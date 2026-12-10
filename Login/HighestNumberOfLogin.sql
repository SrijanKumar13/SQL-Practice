select * from login;

SELECT Date(login_time) AS  LoginDate,
	count(*) AS LoginCount
From Login
group by Date(login_time)
Order by LoginCount desc
Limit 1;    