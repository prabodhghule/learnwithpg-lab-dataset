// Ep 5 · Q1: comp count() by: one row per group
dataset = learnwithpg_lab
| comp count() as events by event_type
| sort desc events
