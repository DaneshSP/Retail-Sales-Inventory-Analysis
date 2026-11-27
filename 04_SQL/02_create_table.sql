USE retail_db;

CREATE TABLE retail_inventory (
    sale_date DATE,
    store_id VARCHAR(10),
    product_id VARCHAR(10),
    category VARCHAR(30),
    region VARCHAR(20),
    inventory_level INT,
    units_sold INT,
    units_ordered INT,
    demand_forecast DECIMAL(10,2),
    price DECIMAL(10,2),
    discount INT,
    weather_condition VARCHAR(20),
    holiday_promotion TINYINT,
    competitor_pricing DECIMAL(10,2),
    seasonality VARCHAR(20)
);