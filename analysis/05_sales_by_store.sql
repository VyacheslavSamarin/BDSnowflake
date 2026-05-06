SELECT
    st.store_name,
    st.store_country,
    COUNT(s.sale_id) AS total_sales,
    SUM(s.sale_quantity) AS total_quantity_sold,
    SUM(s.sale_total_price) AS total_revenue
FROM sales s
JOIN stores st ON s.store_id = st.store_id
GROUP BY st.store_id, st.store_name, st.store_country
ORDER BY total_revenue DESC;