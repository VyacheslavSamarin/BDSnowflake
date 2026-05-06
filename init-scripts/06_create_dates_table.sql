CREATE TABLE IF NOT EXISTS dates (
    date_id SERIAL PRIMARY KEY,
    sale_date DATE,
    day INTEGER,
    month INTEGER,
    year INTEGER,
    quarter INTEGER,
    day_of_week VARCHAR(10),
    is_weekend BOOLEAN
);