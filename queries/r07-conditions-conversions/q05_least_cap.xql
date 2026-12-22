// R07 · Q5: least() caps a number; one empty input makes the result empty, so add coalesce()
dataset = learnwithpg_lab
| filter event_id in (1010, 1028, 1044)
| alter capped = least(bytes_sent, 1000000),
    safe_cap = least(coalesce(bytes_sent, 0), 1000000)
| fields event_id, event_type, bytes_sent, capped, safe_cap
| sort asc event_id
