SELECT date(login_time) AS LoginDate,
       count(*) AS LoginCount
From Login
Group By Date(login_time)
Order by LoginDate;       
