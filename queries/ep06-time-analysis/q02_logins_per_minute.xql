// Ep 6 · Q2: bin puts timestamps into 1-minute buckets; comp counts each bucket
dataset = learnwithpg_lab
| filter event_type = "LOGIN"
| bin event_timestamp span = 1m timeshift = 60
| comp count() as logins by event_timestamp
| sort asc event_timestamp
