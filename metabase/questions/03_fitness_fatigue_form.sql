-- Fitness (42d) vs fatigue (7d) vs form (line, three series)
select day, fitness, fatigue, form
from `strava.fct_daily_fitness`
order by day
