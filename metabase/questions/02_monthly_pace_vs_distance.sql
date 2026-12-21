-- Pace vs distance (combo line + bar). Pace is seconds/km, so format as mm:ss in the card.
select month_start, distance_km, pace_s_per_km, gap_pace_s_per_km
from `strava.fct_monthly_pace`
order by month_start
