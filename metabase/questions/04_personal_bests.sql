-- Personal bests (table). Formats seconds as h:mm:ss.
select
  effort,
  run_date,
  format_time('%T', time(timestamp_seconds(cast(best_time_s as int64)))) as best_time,
  format_time('%M:%S', time(timestamp_seconds(cast(pace_s_per_km as int64)))) as pace_per_km
from `strava.fct_best_efforts`
where is_personal_best
order by effort_distance_m
