SELECT
    p.product_category,
    COUNT(s.sale_id) AS total_sales,
    SUM(s.sale_quantity) AS total_quantity_sold,
    SUM(s.sale_total_price) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_category
ORDER BY total_revenue DESC;