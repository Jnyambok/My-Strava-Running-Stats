-- When do I run? (bar, X: hour of day)
select extract(hour from started_at_local) as start_hour, count(*) as runs
from `strava.fct_runs`
group by start_hour
order by start_hour
