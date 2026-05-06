CREATE TABLE IF NOT EXISTS sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    seller_id INTEGER REFERENCES sellers(seller_id),
    product_id INTEGER REFERENCES products(product_id),
    store_id INTEGER REFERENCES stores(store_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    date_id INTEGER REFERENCES dates(date_id),
    sale_quantity INTEGER,
    sale_total_price DECIMAL(10, 2)
);