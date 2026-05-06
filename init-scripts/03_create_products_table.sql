CREATE TABLE IF NOT EXISTS products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    product_price DECIMAL(10, 2),
    product_quantity INTEGER,
    pet_category VARCHAR(50),
    product_weight DECIMAL(8, 2),
    product_color VARCHAR(30),
    product_size VARCHAR(20),
    product_brand VARCHAR(50),
    product_material VARCHAR(50),
    product_description TEXT,
    product_rating DECIMAL(3, 2),
    product_reviews INTEGER,
    product_release_date DATE,
    product_expiry_date DATE
);