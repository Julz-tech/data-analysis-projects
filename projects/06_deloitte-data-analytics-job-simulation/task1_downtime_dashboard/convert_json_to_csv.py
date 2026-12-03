"""Flatten the nested Daikibo telemetry JSON into a CSV that MySQL can load.

Each JSON record nests location and machine data inside sub objects.
This script pulls every field up to one level, one row per message,
and adds a readable UTC timestamp next to the original millisecond one.
"""
import csv
import json
from datetime import datetime, timezone

input_file = "daikibo-telemetry-data.json"
output_file = "daikibo-telemetry-data.csv"

with open(input_file, "r", encoding="utf-8") as f:
    records = json.load(f)

columns = [
    "deviceID",
    "deviceType",
    "timestamp",
    "timestamp_utc",
    "country",
    "city",
    "area",
    "factory",
    "section",
    "status",
    "temperature",
]

with open(output_file, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=columns)
    writer.writeheader()

    for record in records:
        location = record["location"]
        data = record["data"]
        timestamp = record["timestamp"]

        writer.writerow({
            "deviceID": record["deviceID"],
            "deviceType": record["deviceType"],
            "timestamp": timestamp,
            "timestamp_utc": datetime.fromtimestamp(
                timestamp / 1000, tz=timezone.utc
            ).isoformat(),
            "country": location["country"],
            "city": location["city"],
            "area": location["area"],
            "factory": location["factory"],
            "section": location["section"],
            "status": data["status"],
            "temperature": data["temperature"],
        })

print(f"Records converted: {len(records):,}")
print(f"Output file: {output_file}")
