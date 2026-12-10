select * from Customer;
select * from Orders;

SELECT c.customer_id , c.customer_name
FROM Customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
where o.order_id is NULL;
