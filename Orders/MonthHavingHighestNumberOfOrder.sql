select * from orders;

select month(order_date) AS month,
       count(*) AS TotalCount
from orders
where year(order_date) = 2026
group by month(order_date)
order by TotalCount desc
limit 1;       