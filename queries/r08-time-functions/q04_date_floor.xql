// R08 · Q4: date_floor() rounds down to the start of the hour, so you can count per hour
dataset = learnwithpg_lab
| alter hour_start = date_floor(event_timestamp, "h")
| comp count() as events by hour_start
| sort asc hour_start
