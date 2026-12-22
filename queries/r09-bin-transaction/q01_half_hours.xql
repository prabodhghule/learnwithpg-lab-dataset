// R09 · Q1: 30-minute buckets that start on the clock: timeshift = the span in seconds
dataset = learnwithpg_lab
| bin event_timestamp span = 30m timeshift = 1800
| comp count() as events by event_timestamp
| sort asc event_timestamp
