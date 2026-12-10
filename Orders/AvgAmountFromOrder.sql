select * from orders;

select avg(Amount) AS AvgAmount
from orders
where year(order_date) = 2026;