SELECT
    p.product_name,
    p.product_category,
    SUM(s.sale_quantity) AS total_quantity_sold,
    SUM(s.sale_total_price) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.product_category
ORDER BY total_revenue DESC
LIMIT 10