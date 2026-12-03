# Task 1. Machine Down Time Dashboard

## Background

Daikibo collects telemetry from four factories.

* Daikibo Factory Meiyo (Tokyo, Japan)
* Daikibo Factory Seiko (Osaka, Japan)
* Daikibo Berlin (Berlin, Germany)
* Daikibo Shenzhen (Shenzhen, China)

Each factory has 9 machine types. Every machine sends a message every 10 minutes reporting its status (healthy or unhealthy) and temperature.

Daikibo wanted answers to two questions.

1. In which location did machines break the most?
2. Which machines broke most often in that location?

The task asked for a Tableau dashboard. I used Metabase connected to MySQL instead and built the data pipeline myself.

## The data

`daikibo-telemetry-data.json` holds 160,704 messages from 36 machines (9 per factory). Each record is nested.

```json
{
  "deviceID": "19ff3161-2b3a-40a3-8604-bdc6532d0dab",
  "deviceType": "CNC",
  "timestamp": 1619816400000,
  "location": {
    "country": "japan",
    "city": "tokyo",
    "area": "keiyō-industrial-zone",
    "factory": "daikibo-factory-meiyo",
    "section": "section-1"
  },
  "data": {
    "status": "healthy",
    "temperature": 27
  }
}
```

The brief says the data covers May 2021. The file actually covers 10 days, from 1 to 10 May 2021 (Japan time).

## Method

### Step 1. Flatten the JSON

I used [`convert_json_to_csv.py`](convert_json_to_csv.py). It pulls the nested `location` and `data` fields up to one level, giving one row per message. It also turns the millisecond timestamp into a readable UTC date and time.

```
deviceID,deviceType,timestamp,timestamp_utc,country,city,area,factory,section,status,temperature
19ff3161-...,CNC,1619816400000,2021-04-30T21:00:00+00:00,japan,tokyo,keiyō-industrial-zone,daikibo-factory-meiyo,section-1,healthy,27
```

### Step 2. Load into MySQL

[`load_telemetry.sql`](load_telemetry.sql) creates a `telemetry` table and loads the CSV with `LOAD DATA LOCAL INFILE`. The timestamp is converted to a proper `DATETIME` during the load.

**Checks**

| Check | Result |
|---|---|
| Rows loaded | 160,704 (matches the JSON) |
| Rows skipped | 0 |
| Healthy messages | 160,601 |
| Unhealthy messages | 103 |

### Step 3. Build the dashboard in Metabase

1. Created an **Unhealthy** measure worth 10 for every unhealthy message. Each message covers the 10 minutes since the previous one, so 10 equals 10 minutes of possible down time.
2. Built a **Down Time per Factory** bar chart.
3. Built a **Down Time per Device Type** bar chart.
4. Combined both on one dashboard, with a factory filter that also updates the second chart.
5. Selected the factory with the most down time.

The same logic in SQL is in [`downtime_queries.sql`](downtime_queries.sql).

```sql
SELECT factory,
       SUM(CASE WHEN status = 'unhealthy' THEN 10 ELSE 0 END) AS unhealthy
FROM telemetry
GROUP BY factory
ORDER BY unhealthy DESC;
```

## Results

![Dashboard filtered to Daikibo Factory Seiko](dashboard.png)

**Down time per factory**

| Factory | Down time (minutes) |
|---|---|
| Daikibo Factory Seiko | **480** |
| Daikibo Shenzhen | 420 |
| Daikibo Factory Meiyo | 110 |
| Daikibo Berlin | 20 |

**Where the down time came from**

| Factory | Machine type | Down time (minutes) |
|---|---|---|
| Seiko | LaserWelder | 480 |
| Shenzhen | LaserCutter | 390 |
| Shenzhen | CNC, ConveyorBelt, SpotWelder | 10 each |
| Meiyo | HeavyDutyDrill | 70 |
| Meiyo | LaserCutter | 40 |
| Berlin | Furnace | 20 |

## Discussion

**Answer to question 1:** Daikibo Factory Seiko in Osaka had the most down time, with 480 minutes.

**Answer to question 2:** Every minute of Seiko's down time came from its laser welder. A follow up query showed it was a single machine that reported unhealthy 48 times, about 8 hours in total. That makes the fix very targeted: inspect or service one machine.

**A second hotspot:** Shenzhen came a close second, and almost all of its down time (390 of 420 minutes) came from a laser cutter. Laser equipment caused most of the down time across all four factories.

**Limits:** The data covers 10 days, so a longer period could change the ranking. An unhealthy status counts as 10 minutes of possible down time, not confirmed stoppage.

## Conclusion

Machines broke down most at Daikibo Factory Seiko, and one laser welder caused all of it. Daikibo should start with that machine, then check the laser cutter in Shenzhen.
