SELECT
    d.month,
    d.year,
    COUNT(s.sale_id) AS total_sales,
    SUM(s.sale_quantity) AS total_quantity_sold,
    SUM(s.sale_total_price) AS total_revenue
FROM sales s
JOIN dates d ON s.date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month;