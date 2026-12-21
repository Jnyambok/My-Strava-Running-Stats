# Metabase layer

The same dbt marts as the website, explored in [Metabase](https://www.metabase.com/) instead of a hand-built page. It shows the marts work in a real BI tool, not just my own front end.

![Metabase dashboard, top half](docs/dashboard-top.png)
![Metabase dashboard, bottom half](docs/dashboard-bottom.png)

## Run it (no Docker needed)

Needs Java 21+ and the BigQuery marts built by `python pipeline.py`.

```powershell
# one-time: download the open-source JAR from https://www.metabase.com/start/oss/ into this folder as metabase.jar
java -jar metabase.jar
```

Open http://localhost:3000 and create a local admin account. Then **Admin > Databases > Add database > BigQuery**:

1. In Google Cloud, create a service account with the *BigQuery Data Viewer* and *BigQuery Job User* roles and download its JSON key. Keep it out of git.
2. Upload the key in Metabase and set the dataset filter to `strava`.

## Build the dashboard

Each file in [`questions/`](questions) is one card. In Metabase: **New > SQL query**, paste the file, pick the chart type from the comment on line 1, save, and add it to a dashboard called *Running Stats*.

| Card | Chart |
|---|---|
| 01 Weekly distance | Bar |
| 02 Monthly pace vs distance | Combo |
| 03 Fitness / fatigue / form | Line |
| 04 Personal bests | Table |
| 05 Start hour | Bar |
| 06 Weekday | Bar |

## Notes

- The SQL lives in git so the cards are reviewable and reproducible; Metabase's own export is a paid feature.
- Sandbox tables expire after 60 days, so rerun the pipeline before opening Metabase.
- `metabase.jar` and `metabase.db*` are git-ignored.
