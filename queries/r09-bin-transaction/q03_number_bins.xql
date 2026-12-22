// R09 · Q3: bins = 5 cuts a number field into five equal slices
dataset = learnwithpg_lab
| alter original = event_id
| bin event_id bins = 5
| comp count() as events, min(original) as lowest,
    max(original) as highest by event_id
| sort asc event_id
