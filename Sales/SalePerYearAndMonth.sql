select * from sales;

SELECT year(sale_date) AS SaleYear,
	month(sale_date) AS SaleMonth,
    sum(amount) AS TotalAmount 
From sales
Group by year(sale_date) , month(sale_date)
Order by SaleYear , SaleMonth;    