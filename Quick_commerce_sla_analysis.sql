SELECT * FROM cleaned_delivery_data;

SELECT
	sla_status as delvery_status,
    count(*) as total_orders,
    ROUND(COUNT(*) * 100 / (SELECT count(*) from cleaned_delivery_data)),
    round(avg(cast(replace("time_taken_min", '(min)','')as float)),1) as avg_delivery_time_mins,
    sum(case when sla_status ='Breach' then 50 else 0 end) as estimated_financial_loss_inr
    from cleaned_delivery_data
    GROUP by sla_status;
    
    
SELECT 
    CASE 
        WHEN distance_km <= 2 THEN '1. 0 - 2 km (Hyper-Local)'
        WHEN distance_km <= 4 THEN '2. 2 - 4 km (Standard Zone)'
        WHEN distance_km <= 6 THEN '3. 4 - 6 km (Extended Zone)'
        ELSE '4. 6+ km (High Risk Zone)'
    END AS delivery_zone,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN sla_status = 'Breach' THEN 1 ELSE 0 END) AS breach_orders,
    ROUND(SUM(CASE WHEN sla_status = 'Breach' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS sla_breach_pct
FROM cleaned_delivery_data
WHERE distance_km IS NOT NULL
GROUP BY delivery_zone
ORDER BY delivery_zone;

SELECT 
    road_traffic_den AS traffic_level,
    weathercondition AS weather,
    COUNT(*) AS total_orders,
    ROUND(SUM(CASE WHEN sla_status = 'Breach' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS sla_breach_pct,
    SUM(CASE WHEN sla_status = 'Breach' THEN 50 ELSE 0 END) AS loss_inr
FROM cleaned_delivery_data
WHERE road_traffic_den IS NOT NULL AND weathercondition IS NOT NULL
GROUP BY road_traffic_den, weathercondition
HAVING COUNT(*) > 100
ORDER BY sla_breach_pct DESC
LIMIT 8;

SELECT 
    type_of_vehicle AS vehicle_type,
    type_of_order AS order_category,
    COUNT(*) AS total_orders,
    ROUND(SUM(CASE WHEN sla_status = 'Breach' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS sla_breach_pct
FROM cleaned_delivery_data
WHERE type_of_vehicle IS NOT NULL AND type_of_order IS NOT NULL
GROUP BY type_of_vehicle, type_of_order
ORDER BY sla_breach_pct DESC;

PRAGMA table_info (cleaned_delivery_data)