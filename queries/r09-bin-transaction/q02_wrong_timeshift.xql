// R09 · Q2: the same buckets with timeshift = 60: every bucket starts one minute late
dataset = learnwithpg_lab
| bin event_timestamp span = 30m timeshift = 60
| comp count() as events by event_timestamp
| sort asc event_timestamp
