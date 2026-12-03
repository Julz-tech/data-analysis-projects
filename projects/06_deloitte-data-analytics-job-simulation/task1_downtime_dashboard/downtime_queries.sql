-- The logic behind the two dashboard charts, written in SQL.
-- "Unhealthy" = 10 for every unhealthy message, because each message
-- covers the 10 minutes since the previous one.

-- Chart 1. Down Time per Factory
SELECT factory,
       SUM(CASE WHEN status = 'unhealthy' THEN 10 ELSE 0 END) AS unhealthy
FROM telemetry
GROUP BY factory
ORDER BY unhealthy DESC;
-- daikibo-factory-seiko   480
-- daikibo-shenzhen        420
-- daikibo-factory-meiyo   110
-- daikibo-berlin           20

-- Chart 2. Down Time per Device Type, filtered to the factory with the most down time
SELECT device_type,
       SUM(CASE WHEN status = 'unhealthy' THEN 10 ELSE 0 END) AS unhealthy
FROM telemetry
WHERE factory = 'daikibo-factory-seiko'
GROUP BY device_type
ORDER BY unhealthy DESC;
-- LaserWelder   480, every other device type 0

-- Follow up. How many laser welders caused that down time?
SELECT device_id,
       COUNT(*)      AS unhealthy_messages,
       COUNT(*) * 10 AS unhealthy_minutes
FROM telemetry
WHERE factory = 'daikibo-factory-seiko'
  AND status = 'unhealthy'
GROUP BY device_id;
-- One device: 48 messages, 480 minutes (8 hours)
