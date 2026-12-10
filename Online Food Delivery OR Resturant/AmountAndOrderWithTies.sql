SELECT customer_name, Total_Order
From (
	Select c.customer_name,
    count(o.order_id) AS Total_Order,
    dense_rank() over (
    order by count(o.order_id) desc
    ) AS order_rank
    From Customer c
    Join Orders o
    ON c.customer_id = o.customer_id
    group by c.customer_id , c.customer_name
) x
where order_rank = 1;    