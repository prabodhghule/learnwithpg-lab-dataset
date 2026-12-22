// R09 · Q4: the outlier trap: one huge value pushes everything else into the first bucket
dataset = learnwithpg_lab
| filter bytes_sent != null
| alter original = bytes_sent
| bin bytes_sent bins = 4
| fields event_id, original, bytes_sent
| sort asc original
