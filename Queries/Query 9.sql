SELECT 
    channel,
    CONCAT("$", ROUND(SUM(sold_quantity * gross_price) / 1000000, 2), "M") AS gross_sales_mln,
    CONCAT(ROUND(
        100 * SUM(sold_quantity * gross_price) / 
        SUM(SUM(sold_quantity * gross_price)) OVER (), 2
    ), "%") AS contribution_percent
FROM fact_sales_monthly s
JOIN fact_gross_price g USING (product_code, fiscal_year)
JOIN dim_customer c USING (customer_code)
WHERE fiscal_year = 2020
GROUP BY channel;