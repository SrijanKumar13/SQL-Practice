select * from orders;

select customer_id ,
       sum(amount) AS TotalAmount
from orders
where year(order_date) = 2026
group by customer_id
having sum(amount) = (
        select max(TotalAmount)
        from (
             select sum(amount) AS TotalAmount
             from orders
             where year(order_date) = 2026
             group by customer_id
             )t
	   );