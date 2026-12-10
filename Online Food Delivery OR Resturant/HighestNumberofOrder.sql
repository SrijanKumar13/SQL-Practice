SELECT c.customer_name,
        count(o.order_id) AS Total_Order
FROM Customer c
Join Orders o 
ON c.customer_id = o.customer_id
Group by c.customer_id, c.customer_name
order by Total_Order desc
limit 1;        