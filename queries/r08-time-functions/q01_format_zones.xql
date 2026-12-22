// R08 · Q1: one moment, three clocks: format_timestamp() writes a time as text, in any zone
dataset = learnwithpg_lab
| filter event_id = 1044
| alter utc = format_timestamp("%Y-%m-%d %H:%M:%S", event_timestamp),
    india = format_timestamp("%Y-%m-%d %H:%M:%S", event_timestamp, "Asia/Kolkata"),
    chicago = format_timestamp("%Y-%m-%d %H:%M:%S", event_timestamp, "America/Chicago")
| fields event_id, utc, india, chicago
