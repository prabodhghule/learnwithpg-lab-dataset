// Ep 6 · Q3: timestamp_diff: how long did each source keep trying?
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE"
| comp min(event_timestamp) as first_try, max(event_timestamp) as last_try,
       count() as tries by action_remote_ip
| alter seconds = timestamp_diff(last_try, first_try, "SECOND")
| sort desc tries
