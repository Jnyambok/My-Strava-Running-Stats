-- Weekly distance (bar). X: week_start, Y: distance_km
select week_start, distance_km, runs
from `strava.fct_weekly_runs`
order by week_start
