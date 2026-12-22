// R07 · Q2: the empty-field trap: a test on an empty field is not true, so it lands in else
dataset = learnwithpg_lab
| filter event_id in (1001, 1003, 1044)
| alter careless = if(bytes_sent > 1000000, "large", "small"),
    careful = if(bytes_sent = null, "no data",
      bytes_sent > 1000000, "large", "small")
| fields event_id, event_type, bytes_sent, careless, careful
| sort asc event_id
