select * from customer;

SELECT c.customer_name,
	   sum(o.amount) AS Total_Amount
From Customer c
Join Orders o 
ON c.customer_id = o.customer_id
group by c.customer_id , c.customer_name
Having sum(o.amount) > (
      Select AVG(Total_Spending) 
      From (
      select sum(amount) AS Total_Spending
      From Orders
      group by customer_id
      ) AS customer_totals
);      