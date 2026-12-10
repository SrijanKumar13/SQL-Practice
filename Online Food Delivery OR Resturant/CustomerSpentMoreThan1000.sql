use practice;

SELECT c.customer_name,
	sum(o.amount) AS Total_Amount
    
FROM Customer c
JOIN Orders o 
ON c.customer_id = o.customer_id
Group By c.customer_id , c.customer_name
Having sum(o.amount) > 1000;    