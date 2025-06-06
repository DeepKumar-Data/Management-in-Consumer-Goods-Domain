SELECT 
	MONTHNAME(s.date) AS Month,
	s.fiscal_year AS Year,
    CONCAT("$" , ROUND(SUM(sold_quantity * gross_price) / 1000000,2), "M") AS Gross_sales_amount_millions
FROM fact_sales_monthly s
JOIN fact_gross_price g
USING (product_code, fiscal_year)
JOIN dim_customer c
USING (customer_code)
WHERE 
	c.customer = "Atliq Exclusive"
GROUP BY Month , Year
ORDER BY Year;