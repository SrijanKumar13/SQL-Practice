SELECT customer_name , Total_Amount
From (
     Select c.customer_name,
     sum(o.amount) AS Total_Amount,
     dense_rank() over (
     order by sum(o.amount) desc
     ) AS spend_rank
     From Customer c 
     Join Orders o
     ON c.customer_id = o.customer_id
     Group by c.customer_id , c.customer_name
 ) x
 Where spend_rank = 2;
     
