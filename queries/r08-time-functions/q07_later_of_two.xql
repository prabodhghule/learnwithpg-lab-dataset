// R08 · Q7: the later of two dates: greatest() rejects dates, so use if(), or convert first
dataset = learnwithpg_lab
| filter event_id in (1001, 1044)
| alter alarm = parse_timestamp("%Y-%m-%d %H:%M", "2026-11-30 09:30")
| alter by_if = if(event_timestamp > alarm, event_timestamp, alarm),
    by_epoch = to_timestamp(greatest(to_epoch(event_timestamp, "SECONDS"),
      to_epoch(alarm, "SECONDS")), "SECONDS")
| fields event_id, event_timestamp, by_if, by_epoch
| sort asc event_id
