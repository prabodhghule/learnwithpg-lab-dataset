// Ep 5 · Q5: min and max: first and last failed login per source
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE"
| comp min(event_timestamp) as first_try, max(event_timestamp) as last_try,
       count() as tries by action_remote_ip
| sort desc tries
