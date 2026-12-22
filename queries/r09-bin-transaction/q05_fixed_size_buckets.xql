// R09 · Q5: number buckets of a fixed size: divide, round down, multiply back
dataset = learnwithpg_lab
| filter bytes_sent != null
| alter bucket = multiply(floor(divide(bytes_sent, 10000)), 10000)
| fields event_id, bytes_sent, bucket
| sort asc bytes_sent
