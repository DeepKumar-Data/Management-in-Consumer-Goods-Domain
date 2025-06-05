WITH unique_products AS 
			(SELECT 
				segment,
				COUNT(DISTINCT 
						CASE WHEN fiscal_year = 2020 THEN p.product_code END) AS product_count_2020,
				COUNT(DISTINCT 
						CASE WHEN fiscal_year = 2021 THEN p.product_code END) AS product_count_2021
			FROM dim_product p
			JOIN fact_sales_monthly s
			USING (product_code)
			GROUP BY segment)
                        
SELECT 
	segment,
	product_count_2020,
    product_count_2021,
    (product_count_2021 - product_count_2020) AS difference 
FROM unique_products
ORDER BY difference DESC;