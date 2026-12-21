-- Busiest day of the week (bar). Sort key keeps Monday first.
select
  format_date('%A', run_date) as weekday,
  mod(extract(dayofweek from run_date) + 5, 7) as sort_key,
  count(*) as runs
from `strava.fct_runs`
group by weekday, sort_key
order by sort_key
