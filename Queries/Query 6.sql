SELECT
	c.customer_code,
	c.customer,
	CONCAT(ROUND(AVG(pre_invoice_discount_pct) * 100,2), "%") AS average_discount_percentage
FROM dim_customer c
JOIN fact_pre_invoice_deductions pre
USING (customer_code)
WHERE fiscal_year = 2021
AND market = "INDIA"
GROUP BY customer_code
ORDER BY AVG(pre_invoice_discount_pct) DESC
LIMIT 5