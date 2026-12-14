DROP TABLE IF EXISTS fact_car_wholesales CASCADE;
DROP TABLE IF EXISTS fact_category_performance CASCADE;
DROP TABLE IF EXISTS fact_brand_performance CASCADE;
DROP TABLE IF EXISTS dim_car_model CASCADE;
DROP TABLE IF EXISTS dim_category CASCADE;
DROP TABLE IF EXISTS dim_brand CASCADE;
-- ==========================================
-- 1. DIMENSION TABLES
-- ==========================================
CREATE TABLE dim_brand (
    brand_id SERIAL PRIMARY KEY,
    brand_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE dim_category (
    category_id SERIAL PRIMARY KEY,
    category_code VARCHAR(10),
    category_name VARCHAR(150) NOT NULL,
    sub_category VARCHAR(150) DEFAULT 'ALL',
    UNIQUE (category_name, sub_category)
);

CREATE TABLE dim_car_model (
    model_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES dim_brand(brand_id),
    category_id INT REFERENCES dim_category(category_id),
    model_name VARCHAR(200) NOT NULL,
    cc_or_gvw VARCHAR(50),
    transmission VARCHAR(30),
    fuel_type VARCHAR(30),
    drive_type VARCHAR(30),
    origin_country VARCHAR(60),
    UNIQUE (brand_id, model_name, transmission, fuel_type)
);

-- ==========================================
-- 2. FACT TABLES (Monthly Unpivoted Grain)
-- ==========================================
CREATE TABLE fact_brand_performance (
    fact_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES dim_brand(brand_id),
    metric_type VARCHAR(30) NOT NULL, -- 'WHOLESALES', 'RETAIL', 'PRODUCTION', 'EXPORT_CBU', 'IMPORT_CBU'
    year_num INT DEFAULT 2026,
    month_num INT NOT NULL,           -- 1 to 10 (Jan to Oct)
    month_name VARCHAR(10) NOT NULL,
    units INT NOT NULL DEFAULT 0,
    UNIQUE (brand_id, metric_type, year_num, month_num)
);

CREATE TABLE fact_category_performance (
    fact_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES dim_category(category_id),
    metric_type VARCHAR(30) NOT NULL, -- 'WHOLESALES', 'RETAIL', 'PRODUCTION'
    year_num INT DEFAULT 2026,
    month_num INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    units INT NOT NULL DEFAULT 0,
    UNIQUE (category_id, metric_type, year_num, month_num)
);

CREATE TABLE fact_car_wholesales (
    fact_id SERIAL PRIMARY KEY,
    model_id INT REFERENCES dim_car_model(model_id),
    brand_id INT REFERENCES dim_brand(brand_id),
    category_id INT REFERENCES dim_category(category_id),
    year_num INT DEFAULT 2026,
    month_num INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    units INT NOT NULL DEFAULT 0,
    UNIQUE (model_id, year_num, month_num)
);