SELECT c.customer_name,
	   count(o.order_id) AS Total_Order,
       sum(o.amount) AS Total_Amount
FROM Customer c 
Join Orders o 
ON c.customer_id = o.customer_id
Group By c.customer_id , c.customer_name
Having count(o.order_id) > 1
AND sum(o.amount) > 1000;       