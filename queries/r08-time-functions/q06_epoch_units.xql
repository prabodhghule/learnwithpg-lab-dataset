// R08 · Q6: the epoch trap: the wrong unit gives a date in 1970, not an error
dataset = learnwithpg_lab
| filter event_id = 1044
| alter epoch = to_epoch(event_timestamp, "SECONDS")
| alter correct = format_timestamp("%Y-%m-%d", to_timestamp(epoch, "SECONDS")),
    wrong_unit = format_timestamp("%Y-%m-%d", to_timestamp(epoch, "MILLIS"))
| fields epoch, correct, wrong_unit
