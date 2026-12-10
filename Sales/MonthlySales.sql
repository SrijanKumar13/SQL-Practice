
SELECT month(sale_date) AS month,
       sum(amount) AS TotalSale
From Sales
group by month(sale_date)
Order by month;  
