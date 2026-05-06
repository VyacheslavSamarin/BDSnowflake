SELECT
    c.customer_country,
    COUNT(s.sale_id) AS total_sales,
    SUM(s.sale_quantity) AS total_quantity_sold,
    SUM(s.sale_total_price) AS total_revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_country
ORDER BY total_revenue DESC;