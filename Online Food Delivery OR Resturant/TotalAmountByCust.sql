SELECT c.customer_name,
	   coalesce(sum(o.amount), 0) AS Total_Amount
from Customer c
Left Join Orders o 
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name      