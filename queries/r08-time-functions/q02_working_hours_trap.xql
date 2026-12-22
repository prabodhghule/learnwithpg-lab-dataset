// R08 · Q2: the time-zone trap: extract_time() always answers in UTC
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "SUCCESS"
| alter utc_hour = extract_time(event_timestamp, "HOUR"),
    local_hour = to_integer(format_timestamp("%H", event_timestamp, "Asia/Kolkata"))
| alter wrong = if(utc_hour < 9, "too early", "ok"),
    right = if(local_hour < 9, "too early", "ok")
| fields event_id, utc_hour, local_hour, wrong, right
| sort asc event_id
