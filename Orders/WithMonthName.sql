select month(order_date) AS month,
       monthname(order_date) AS monthname,
       count(*) AS TotalCount
from orders
where year(order_date) = 2026
group by month(order_date) , monthname(order_date)
order by TotalCount desc
limit 1;       
