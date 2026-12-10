// R04 · Q3: one huge value pulls the average; the median doesn't move
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| comp avg(bytes_sent) as average_bytes, median(bytes_sent) as median_bytes,
       count() as connections
