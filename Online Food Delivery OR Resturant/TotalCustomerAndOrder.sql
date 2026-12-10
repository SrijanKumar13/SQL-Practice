SELECT c.customer_name,
	count(o.order_id) AS Total_Order
from Customer c
Left Join Orders o
ON c.customer_id = o.customer_id
group by c.customer_id , c.customer_name;    