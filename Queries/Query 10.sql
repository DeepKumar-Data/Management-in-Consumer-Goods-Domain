WITH top_sold_products AS 
				(SELECT 
					division,
					p.product_code,
					product,
					SUM(sold_quantity) AS total_sold_quantity
				FROM dim_product p
				JOIN fact_sales_monthly s
				USING (product_code)
				WHERE 
					fiscal_year = 2020
				GROUP BY division, p.product_code
				ORDER BY SUM(sold_quantity) DESC),
                    
ranked_products AS 
				(SELECT 
					division,
					product_code,
					product,
					total_sold_quantity,
					DENSE_RANK() OVER(PARTITION BY division ORDER BY total_sold_quantity DESC) AS rank_order
				FROM top_sold_products)

SELECT 
	*
FROM ranked_products
WHERE rank_order <= 3;
