SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS month,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(units_sold * price), 2) AS total_revenue
FROM retail_inventory
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY month;