CREATE TABLE ecommerce_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    brand VARCHAR(100),
    price NUMERIC(10,2),
    discount_pct NUMERIC(5,2),
    final_price NUMERIC(10,2),
    rating NUMERIC(3,1),
    num_reviews INT,
    delivery_time_min INT,
    city VARCHAR(100),
    seller VARCHAR(100),
    stock INT,
    sold_quantity INT,
    profit_margin_pct NUMERIC(5,2),
    is_organic BOOLEAN,
    packaging_type VARCHAR(100),
    weight_g INT,
    shelf_life_days INT,
    reorder_level INT,
    demand_index INT,
    date_added DATE,
    expiry_date DATE,
    offer_type VARCHAR(100),
    delivery_status VARCHAR(100)
);

select * from ecommerce_products;


--Total products--
SELECT COUNT(*)
FROM ecommerce_products;

--Products by category--
SELECT category, COUNT(*)
FROM ecommerce_products
GROUP BY category;

--Top 10 selling products--
SELECT product_name, sold_quantity
FROM ecommerce_products
ORDER BY sold_quantity DESC
LIMIT 10;

--Data Cleaning--

--Find duplicate product IDs--
SELECT product_id, COUNT(*)
FROM ecommerce_products
GROUP BY product_id
HAVING COUNT(*) > 1;

--Check NULL values--
SELECT
    COUNT(*) FILTER (WHERE product_name IS NULL) AS missing_product_names,
    COUNT(*) FILTER (WHERE category IS NULL) AS missing_categories,
    COUNT(*) FILTER (WHERE price IS NULL) AS missing_prices,
    COUNT(*) FILTER (WHERE rating IS NULL) AS missing_ratings,
    COUNT(*) FILTER (WHERE stock IS NULL) AS missing_stock
FROM ecommerce_products;

--Check NULL values in all 25 columns--
SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id_null,
    COUNT(*) FILTER (WHERE brand IS NULL) AS brand_null,
    COUNT(*) FILTER (WHERE discount_pct IS NULL) AS discount_null,
    COUNT(*) FILTER (WHERE final_price IS NULL) AS final_price_null,
    COUNT(*) FILTER (WHERE num_reviews IS NULL) AS reviews_null,
    COUNT(*) FILTER (WHERE delivery_time_min IS NULL) AS delivery_time_null,
    COUNT(*) FILTER (WHERE city IS NULL) AS city_null,
    COUNT(*) FILTER (WHERE seller IS NULL) AS seller_null,
    COUNT(*) FILTER (WHERE sold_quantity IS NULL) AS sold_quantity_null,
    COUNT(*) FILTER (WHERE profit_margin_pct IS NULL) AS profit_null,
    COUNT(*) FILTER (WHERE is_organic IS NULL) AS organic_null,
    COUNT(*) FILTER (WHERE packaging_type IS NULL) AS packaging_null,
    COUNT(*) FILTER (WHERE weight_g IS NULL) AS weight_null,
    COUNT(*) FILTER (WHERE shelf_life_days IS NULL) AS shelf_life_null,
    COUNT(*) FILTER (WHERE reorder_level IS NULL) AS reorder_null,
    COUNT(*) FILTER (WHERE demand_index IS NULL) AS demand_null,
    COUNT(*) FILTER (WHERE date_added IS NULL) AS date_added_null,
    COUNT(*) FILTER (WHERE expiry_date IS NULL) AS expiry_null,
    COUNT(*) FILTER (WHERE offer_type IS NULL) AS offer_null,
    COUNT(*) FILTER (WHERE delivery_status IS NULL) AS delivery_status_null
FROM ecommerce_products;

SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id_null,
    COUNT(*) FILTER (WHERE brand IS NULL) AS brand_null,
    COUNT(*) FILTER (WHERE discount_pct IS NULL) AS discount_null,
    COUNT(*) FILTER (WHERE final_price IS NULL) AS final_price_null,
    COUNT(*) FILTER (WHERE num_reviews IS NULL) AS reviews_null,
    COUNT(*) FILTER (WHERE delivery_time_min IS NULL) AS delivery_time_null,
    COUNT(*) FILTER (WHERE city IS NULL) AS city_null,
    COUNT(*) FILTER (WHERE seller IS NULL) AS seller_null,
    COUNT(*) FILTER (WHERE sold_quantity IS NULL) AS sold_quantity_null,
    COUNT(*) FILTER (WHERE profit_margin_pct IS NULL) AS profit_null,
    COUNT(*) FILTER (WHERE is_organic IS NULL) AS organic_null,
    COUNT(*) FILTER (WHERE packaging_type IS NULL) AS packaging_null,
    COUNT(*) FILTER (WHERE weight_g IS NULL) AS weight_null,
    COUNT(*) FILTER (WHERE shelf_life_days IS NULL) AS shelf_life_null,
    COUNT(*) FILTER (WHERE reorder_level IS NULL) AS reorder_null,
    COUNT(*) FILTER (WHERE demand_index IS NULL) AS demand_null,
    COUNT(*) FILTER (WHERE date_added IS NULL) AS date_added_null,
    COUNT(*) FILTER (WHERE expiry_date IS NULL) AS expiry_null,
    COUNT(*) FILTER (WHERE offer_type IS NULL) AS offer_null,
    COUNT(*) FILTER (WHERE delivery_status IS NULL) AS delivery_status_null
FROM ecommerce_products;

SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id_null,
    COUNT(*) FILTER (WHERE brand IS NULL) AS brand_null,
    COUNT(*) FILTER (WHERE discount_pct IS NULL) AS discount_null,
    COUNT(*) FILTER (WHERE final_price IS NULL) AS final_price_null,
    COUNT(*) FILTER (WHERE num_reviews IS NULL) AS reviews_null,
    COUNT(*) FILTER (WHERE delivery_time_min IS NULL) AS delivery_time_null,
    COUNT(*) FILTER (WHERE city IS NULL) AS city_null,
    COUNT(*) FILTER (WHERE seller IS NULL) AS seller_null,
    COUNT(*) FILTER (WHERE sold_quantity IS NULL) AS sold_quantity_null,
    COUNT(*) FILTER (WHERE profit_margin_pct IS NULL) AS profit_null,
    COUNT(*) FILTER (WHERE is_organic IS NULL) AS organic_null,
    COUNT(*) FILTER (WHERE packaging_type IS NULL) AS packaging_null,
    COUNT(*) FILTER (WHERE weight_g IS NULL) AS weight_null,
    COUNT(*) FILTER (WHERE shelf_life_days IS NULL) AS shelf_life_null,
    COUNT(*) FILTER (WHERE reorder_level IS NULL) AS reorder_null,
    COUNT(*) FILTER (WHERE demand_index IS NULL) AS demand_null,
    COUNT(*) FILTER (WHERE date_added IS NULL) AS date_added_null,
    COUNT(*) FILTER (WHERE expiry_date IS NULL) AS expiry_null,
    COUNT(*) FILTER (WHERE offer_type IS NULL) AS offer_null,
    COUNT(*) FILTER (WHERE delivery_status IS NULL) AS delivery_status_null
FROM ecommerce_products;

--Check Duplicate Records--
SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM ecommerce_products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM ecommerce_products
GROUP BY product_id;

--Check Negative Prices--
SELECT *
FROM ecommerce_products
WHERE price < 0
   OR final_price < 0;

--Check Invalid Ratings--
SELECT *
FROM ecommerce_products
WHERE rating < 0
   OR rating > 5;

--Check Negative Stock Values--
SELECT *
FROM ecommerce_products
WHERE stock < 0;

--Check Invalid Dates--
SELECT *
FROM ecommerce_products
WHERE expiry_date < date_added;


--Normalization--
-- 1 dim_product--
CREATE TABLE dim_product (
    product_key SERIAL PRIMARY KEY,
    product_id INT UNIQUE,
    product_name VARCHAR(255),
    category VARCHAR(100),
    brand VARCHAR(100),
    is_organic BOOLEAN,
    packaging_type VARCHAR(100),
    weight_g INT,
    shelf_life_days INT,
    reorder_level INT
);

INSERT INTO dim_product (
    product_id,
    product_name,
    category,
    brand,
    is_organic,
    packaging_type,
    weight_g,
    shelf_life_days,
    reorder_level
)
SELECT DISTINCT
    product_id,
    product_name,
    category,
    brand,
    is_organic,
    packaging_type,
    weight_g,
    shelf_life_days,
    reorder_level
FROM ecommerce_products
ON CONFLICT (product_id) DO NOTHING;

--2 dim_seller--
CREATE TABLE dim_seller (
    seller_key SERIAL PRIMARY KEY,
    seller_name VARCHAR(100) UNIQUE
);
INSERT INTO dim_seller (seller_name)
SELECT DISTINCT seller
FROM ecommerce_products
WHERE seller IS NOT NULL;

--3 dim_location--
CREATE TABLE dim_location (
    location_key SERIAL PRIMARY KEY,
    city VARCHAR(100) UNIQUE
);
INSERT INTO dim_location (city)
SELECT DISTINCT city
FROM ecommerce_products
WHERE city IS NOT NULL;

--4 dim_offer--
CREATE TABLE dim_offer (
    offer_key SERIAL PRIMARY KEY,
    offer_type VARCHAR(100) UNIQUE
);
INSERT INTO dim_offer (offer_type)
SELECT DISTINCT
    COALESCE(NULLIF(TRIM(offer_type), ''), 'No Offer')
FROM ecommerce_products;

--5 dim_delivery--
CREATE TABLE dim_delivery (
    delivery_key SERIAL PRIMARY KEY,
    delivery_status VARCHAR(50) UNIQUE,
    delivery_time_min INT
);

ALTER TABLE dim_delivery
DROP CONSTRAINT dim_delivery_delivery_status_key;

INSERT INTO dim_delivery (
    delivery_status,
    delivery_time_min
)
SELECT DISTINCT
    delivery_status,
    delivery_time_min
FROM ecommerce_products;

--6 dim_date--
CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE UNIQUE,
    day INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT,
    year INT
);
INSERT INTO dim_date (
    date_key,
    full_date,
    day,
    month,
    month_name,
    quarter,
    year
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d,
    EXTRACT(DAY FROM d)::INT,
    EXTRACT(MONTH FROM d)::INT,
    TO_CHAR(d, 'Month'),
    EXTRACT(QUARTER FROM d)::INT,
    EXTRACT(YEAR FROM d)::INT
FROM generate_series(
    (
        SELECT LEAST(
            MIN(date_added::DATE),
            MIN(expiry_date::DATE)
        )
        FROM ecommerce_products
    ),
    (
        SELECT GREATEST(
            MAX(date_added::DATE),
            MAX(expiry_date::DATE)
        )
        FROM ecommerce_products
    ),
    INTERVAL '1 day'
) AS dates(d);

--Fact Product Performance--
CREATE TABLE fact_product_performance (
    fact_key SERIAL PRIMARY KEY,

    product_key INT REFERENCES dim_product(product_key),

    seller_key INT REFERENCES dim_seller(seller_key),

    location_key INT REFERENCES dim_location(location_key),

    offer_key INT REFERENCES dim_offer(offer_key),

    delivery_key INT REFERENCES dim_delivery(delivery_key),

    date_added_key INT REFERENCES dim_date(date_key),

    expiry_date_key INT REFERENCES dim_date(date_key),

    price NUMERIC(10,2),

    discount_pct NUMERIC(5,2),

    final_price NUMERIC(10,2),

    rating NUMERIC(3,2),

    num_reviews INT,

    stock INT,

    sold_quantity INT,

    profit_margin_pct NUMERIC(5,2),

    demand_index INT,

    estimated_revenue NUMERIC(15,2),

    estimated_profit NUMERIC(15,2)
);
INSERT INTO fact_product_performance (
    product_key,
    seller_key,
    location_key,
    offer_key,
    delivery_key,
    date_added_key,
    expiry_date_key,
    price,
    discount_pct,
    final_price,
    rating,
    num_reviews,
    stock,
    sold_quantity,
    profit_margin_pct,
    demand_index,
    estimated_revenue,
    estimated_profit
)
SELECT
    p.product_key,
    s.seller_key,
    l.location_key,
    o.offer_key,
    de.delivery_key,
    da.date_key,
    ex.date_key,
    e.price,
    e.discount_pct,
    e.final_price,
    e.rating,
    e.num_reviews,
    e.stock,
    e.sold_quantity,
    e.profit_margin_pct,
    e.demand_index,

    (e.final_price * e.sold_quantity),

    (
        e.final_price *
        e.sold_quantity *
        e.profit_margin_pct / 100
    )

FROM ecommerce_products e

JOIN dim_product p
    ON e.product_id = p.product_id

JOIN dim_seller s
    ON e.seller = s.seller_name

JOIN dim_location l
    ON e.city = l.city

JOIN dim_offer o
    ON COALESCE(NULLIF(TRIM(e.offer_type), ''), 'No Offer')
       = o.offer_type

JOIN dim_delivery de
    ON e.delivery_status = de.delivery_status
   AND e.delivery_time_min = de.delivery_time_min

JOIN dim_date da
    ON e.date_added::DATE = da.full_date

JOIN dim_date ex
    ON e.expiry_date::DATE = ex.full_date;

select * from dim_product;
select * from dim_seller;
select * from dim_location;
select * from dim_offer;
select * from dim_delivery;
select * from dim_date;


-- Business_Analysis--

--Which product category generates the highest revenue?--
SELECT
    p.category,
    SUM(f.estimated_revenue) AS total_revenue,
    SUM(f.sold_quantity) AS total_units_sold
FROM fact_product_performance f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_revenue DESC;

--Which are the top 10 best-selling products?--
SELECT
    p.product_name,
    p.category,
    SUM(f.sold_quantity) AS total_units_sold
FROM fact_product_performance f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.product_name, p.category
ORDER BY total_units_sold DESC
LIMIT 10;

--Which sellers generate the highest revenue?--
SELECT
    s.seller_name,
    SUM(f.estimated_revenue) AS total_revenue,
    SUM(f.sold_quantity) AS total_units_sold
FROM fact_product_performance f
JOIN dim_seller s
    ON f.seller_key = s.seller_key
GROUP BY s.seller_name
ORDER BY total_revenue DESC;

--Which city generates the highest revenue?--
SELECT
    l.city,
    SUM(f.estimated_revenue) AS total_revenue,
    SUM(f.sold_quantity) AS total_units_sold
FROM fact_product_performance f
JOIN dim_location l
    ON f.location_key = l.location_key
GROUP BY l.city
ORDER BY total_revenue DESC;

--Which offer type generates the highest revenue?--
SELECT
    o.offer_type,
    SUM(f.estimated_revenue) AS total_revenue,
    SUM(f.sold_quantity) AS total_units_sold,
    COUNT(*) AS total_products
FROM fact_product_performance f
JOIN dim_offer o
    ON f.offer_key = o.offer_key
GROUP BY o.offer_type
ORDER BY total_revenue DESC;

--Which delivery status has the highest sales quantity?
SELECT
    d.delivery_status,
    COUNT(*) AS total_products,
    SUM(f.sold_quantity) AS total_units_sold,
    SUM(f.estimated_revenue) AS total_revenue,
    ROUND(AVG(d.delivery_time_min), 2) AS avg_delivery_time
FROM fact_product_performance f
JOIN dim_delivery d
    ON f.delivery_key = d.delivery_key
GROUP BY d.delivery_status
ORDER BY total_units_sold DESC;

--Do organic products generate more revenue than non-organic products?--
SELECT
    CASE
        WHEN p.is_organic = TRUE THEN 'Organic'
        ELSE 'Non-Organic'
    END AS product_type,
    COUNT(*) AS total_products,
    SUM(f.sold_quantity) AS total_units_sold,
    SUM(f.estimated_revenue) AS total_revenue
FROM fact_product_performance f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.is_organic
ORDER BY total_revenue DESC;

-- Which products have high demand but low stock?
SELECT
    p.product_name,
    p.category,
    f.stock,
    f.sold_quantity,
    f.demand_index,
    p.reorder_level
FROM fact_product_performance f
JOIN dim_product p
    ON f.product_key = p.product_key
WHERE f.demand_index >= 80
  AND f.stock < 100
ORDER BY f.demand_index DESC, f.stock ASC;

--Which brands have the highest average customer ratings?--
SELECT
    p.brand,
    ROUND(AVG(f.rating), 2) AS average_rating,
    SUM(f.num_reviews) AS total_reviews,
    SUM(f.sold_quantity) AS total_units_sold
FROM fact_product_performance f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.brand
ORDER BY average_rating DESC;

--How many products were added each month?--
SELECT
    d.year,
    d.month,
    d.month_name,
    COUNT(*) AS total_products_added
FROM fact_product_performance f
JOIN dim_date d
    ON f.date_added_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

--How does revenue differ between products with offers and products without offers?
SELECT
    COALESCE(o.offer_type, 'No Offer') AS offer_type,
    SUM(f.estimated_revenue) AS total_revenue,
    SUM(f.sold_quantity) AS total_sold
FROM fact_product_performance f
LEFT JOIN dim_offer o
    ON f.offer_key = o.offer_key
GROUP BY COALESCE(o.offer_type, 'No Offer')
ORDER BY total_revenue DESC;

--Calculate Business KPIs--
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT category) AS total_categories,
    COUNT(DISTINCT brand) AS total_brands,
    COALESCE(SUM(stock), 0) AS total_stock,
    COALESCE(SUM(sold_quantity), 0) AS total_sold_quantity,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(discount_pct), 2) AS average_discount
FROM ecommerce_products;



SELECT COUNT(DISTINCT product_id) AS unique_products
FROM ecommerce_products;

