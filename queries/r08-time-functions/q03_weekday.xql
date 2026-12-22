// R08 · Q3: which day was it? as a number, and as a name
dataset = learnwithpg_lab
| filter event_id = 1044
| alter day_number = extract_time(event_timestamp, "DAYOFWEEK"),
    day_name = format_timestamp("%A", event_timestamp)
| fields event_id, day_number, day_name
