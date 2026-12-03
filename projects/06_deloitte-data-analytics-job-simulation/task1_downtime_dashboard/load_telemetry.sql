-- Load the flattened Daikibo telemetry CSV into MySQL.

-- 1. Allow loading files from the local computer
SET GLOBAL local_infile = ON;

-- 2. Create and select the database
CREATE DATABASE IF NOT EXISTS daikibo;
USE daikibo;

-- 3. Create the table (one row per telemetry message)
CREATE TABLE telemetry (
    device_id          CHAR(36),
    device_type        VARCHAR(50),
    event_timestamp_ms BIGINT,
    timestamp_utc      DATETIME,
    country            VARCHAR(100),
    city               VARCHAR(100),
    area               VARCHAR(150),
    factory            VARCHAR(150),
    section            VARCHAR(100),
    status             VARCHAR(20),
    temperature        DECIMAL(5,2)
);

-- 4. Load the CSV. The ISO timestamp is trimmed to 19 characters
--    (dropping "+00:00") and converted to a DATETIME.
LOAD DATA LOCAL INFILE 'daikibo-telemetry-data.csv'
INTO TABLE telemetry
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    @device_id, @device_type, @event_timestamp_ms, @timestamp_utc,
    @country, @city, @area, @factory, @section, @status, @temperature
)
SET
    device_id          = @device_id,
    device_type        = @device_type,
    event_timestamp_ms = @event_timestamp_ms,
    timestamp_utc      = STR_TO_DATE(LEFT(@timestamp_utc, 19), '%Y-%m-%dT%H:%i:%s'),
    country            = @country,
    city               = @city,
    area               = @area,
    factory            = @factory,
    section            = @section,
    status             = @status,
    temperature        = @temperature;
-- Result: 160,704 rows loaded, 0 skipped, 0 warnings

-- 5. Check the load
SELECT COUNT(*) AS total_records FROM telemetry;
-- 160,704

SELECT status, COUNT(*) AS records
FROM telemetry
GROUP BY status;
-- healthy    160,601
-- unhealthy      103
