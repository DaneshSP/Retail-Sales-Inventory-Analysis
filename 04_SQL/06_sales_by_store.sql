SELECT 
    store_id,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(units_sold * price), 2) AS total_revenue
FROM retail_inventory
GROUP BY store_id
ORDER BY total_revenue DESC;