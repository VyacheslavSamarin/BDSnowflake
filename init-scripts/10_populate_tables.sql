INSERT INTO customers (customer_first_name, customer_last_name, customer_age, customer_email,
                       customer_country, customer_postal_code, customer_pet_type, customer_pet_name,
                       customer_pet_breed)
SELECT DISTINCT customer_first_name, customer_last_name, customer_age, customer_email,
                customer_country, customer_postal_code, customer_pet_type, customer_pet_name,
                customer_pet_breed
FROM temp_data
WHERE customer_first_name IS NOT NULL;

INSERT INTO sellers (seller_first_name, seller_last_name, seller_email,
                     seller_country, seller_postal_code)
SELECT DISTINCT seller_first_name, seller_last_name, seller_email,
                seller_country, seller_postal_code
FROM temp_data
WHERE seller_first_name IS NOT NULL;

INSERT INTO products (product_name, product_category, product_price, product_quantity,
                      pet_category, product_weight, product_color, product_size,
                      product_brand, product_material, product_description, product_rating,
                      product_reviews, product_release_date, product_expiry_date)
SELECT DISTINCT product_name, product_category, product_price, product_quantity,
                pet_category, product_weight, product_color, product_size,
                product_brand, product_material, product_description, product_rating,
                product_reviews, product_release_date, product_expiry_date
FROM temp_data
WHERE product_name IS NOT NULL;

INSERT INTO stores (store_name, store_location, store_city, store_state,
                    store_country, store_phone, store_email)
SELECT DISTINCT store_name, store_location, store_city, store_state,
                store_country, store_phone, store_email
FROM temp_data
WHERE store_name IS NOT NULL;

INSERT INTO suppliers (supplier_name, supplier_contact, supplier_email,
                       supplier_phone, supplier_address, supplier_city, supplier_country)
SELECT DISTINCT supplier_name, supplier_contact, supplier_email,
                supplier_phone, supplier_address, supplier_city, supplier_country
FROM temp_data
WHERE supplier_name IS NOT NULL;

INSERT INTO dates (sale_date, day, month, year, quarter, day_of_week, is_weekend)
SELECT DISTINCT
    sale_date,
    EXTRACT(day FROM sale_date) AS day,
    EXTRACT(month FROM sale_date) AS month,
    EXTRACT(year FROM sale_date) AS year,
    EXTRACT(quarter FROM sale_date) AS quarter,
    TO_CHAR(sale_date, 'Day') AS day_of_week,
    CASE
        WHEN EXTRACT(dow FROM sale_date) IN (0, 6) THEN true
        ELSE false
    END AS is_weekend
FROM temp_data
WHERE sale_date IS NOT NULL;

INSERT INTO sales (customer_id, seller_id, product_id, store_id, supplier_id, date_id,
                   sale_quantity, sale_total_price)
SELECT
    c.customer_id,
    s.seller_id,
    (SELECT MIN(product_id) FROM products p
     WHERE p.product_name = t.product_name
       AND p.product_category = t.product_category) AS product_id,
    st.store_id,
    sup.supplier_id,
    d.date_id,
    t.sale_quantity,
    t.sale_total_price
FROM temp_data t
JOIN customers c ON c.customer_first_name = t.customer_first_name
                 AND c.customer_last_name = t.customer_last_name
                 AND c.customer_email = t.customer_email
JOIN sellers s ON s.seller_first_name = t.seller_first_name
               AND s.seller_last_name = t.seller_last_name
               AND s.seller_email = t.seller_email
JOIN stores st ON st.store_name = t.store_name
               AND st.store_email = t.store_email
JOIN suppliers sup ON sup.supplier_name = t.supplier_name
                   AND sup.supplier_email = t.supplier_email
JOIN dates d ON d.sale_date = t.sale_date;