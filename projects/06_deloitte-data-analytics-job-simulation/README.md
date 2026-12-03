# Deloitte Data Analytics Job Simulation

My work from the Deloitte Australia Data Analytics job simulation on Forage, completed in 2026.

## About the program

The client, Daikibo Industrials, is a manufacturing company with four factories in Japan, Germany and China. Deloitte's team helped Daikibo with two problems.

1. **Machine down time:** Daikibo collected telemetry from every machine and wanted to know where machines broke down most.
2. **Gender pay equality:** After internal complaints, Daikibo asked for help classifying pay equality scores across job roles and factories.

| Task | Question | What I did | Tools |
|---|---|---|---|
| [1. Down time dashboard](task1_downtime_dashboard/) | In which factory did machines break the most, and which machines? | Converted 160,704 JSON records to CSV, loaded them into MySQL, and built a two chart dashboard with a factory filter | Python, MySQL, Metabase |
| [2. Pay equality classification](task2_pay_equality/) | How fair is pay for each job role in each factory? | Classified 37 equality scores as Fair, Unfair or Highly Discriminative | Excel |

## Key results

* **Daikibo Factory Seiko (Osaka) had the most down time**, with 480 minutes. Shenzhen followed with 420.
* **All of Seiko's down time came from one laser welder:** It sent 48 unhealthy messages, which adds up to 8 hours.
* **Pay equality:** 19 job roles scored Fair, 11 Unfair and 7 Highly Discriminative.

![Dashboard](task1_downtime_dashboard/dashboard.png)

## Note on the tool used

Even though the task asked for Tableau, I used **Metabase** connected to a **MySQL** database instead, which meant building the full pipeline myself.

1. Flatten the nested JSON into a CSV with Python
2. Design a MySQL table and load the CSV
3. Connect Metabase to the database and build the charts and dashboard filter

The dashboard meets every requirement of the task: an Unhealthy measure worth 10 minutes per unhealthy message, a Down Time per Factory chart, a Down Time per Device Type chart, and a dashboard where selecting a factory filters the second chart.

## Skills

* **Data engineering:** Flattening nested JSON, converting timestamps, and loading data into MySQL with `LOAD DATA LOCAL INFILE`
* **SQL:** Table design, data checks with `GROUP BY`, and conditional aggregation with `SUM(CASE WHEN ...)`
* **Data visualisation:** Bar charts and an interactive, filtered dashboard in Metabase
* **Root cause analysis:** Tracing down time from factory level to a single machine
* **Excel:** Classifying data with nested `IF` and `ABS` formulas
* **Client communication:** Turning findings into plain language answers

## Repository structure

```
deloitte-data-analytics-job-simulation/
├── README.md
├── task1_downtime_dashboard/
│   ├── README.md
│   ├── convert_json_to_csv.py              flattens the JSON into a CSV
│   ├── load_telemetry.sql                  creates the MySQL table and loads the CSV
│   ├── downtime_queries.sql                the dashboard logic written in SQL
│   ├── dashboard.png                       the final dashboard, filtered to Seiko
│   └── data/
│       └── daikibo-telemetry-data.json.zip the raw telemetry data
└── task2_pay_equality/
    ├── README.md
    └── Equality_Table.xlsx                 the classified table, with formulas
```

## Note on the data

All data comes from the Forage simulation.
