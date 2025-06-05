SELECT 
	p.product_code,
    p.product,
    CONCAT("$" ,ROUND(manufacturing_cost,2)) AS manufacturing_cost
FROM dim_product p
JOIN fact_manufacturing_cost m
USING (product_code)
WHERE 
	manufacturing_cost = (SELECT MAX(manufacturing_cost) FROM fact_manufacturing_cost) OR
	manufacturing_cost = (SELECT MIN(manufacturing_cost) FROM fact_manufacturing_cost)
ORDER BY manufacturing_cost DESC