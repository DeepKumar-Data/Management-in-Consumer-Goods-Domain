WITH unique_products AS 
		(SELECT 
			COUNT(DISTINCT CASE WHEN fiscal_year = 2020 THEN p.product_code END) AS unique_product_2020,
			COUNT(DISTINCT CASE WHEN fiscal_year = 2021 THEN p.product_code END) AS unique_product_2021
		FROM dim_product p
		JOIN fact_sales_monthly s
		USING (product_code)
		)
                        
SELECT 
	unique_product_2020,
    unique_product_2021,
    (unique_product_2021 - unique_product_2020) *100 / unique_product_2020 AS percentage_chg 
FROM unique_products;