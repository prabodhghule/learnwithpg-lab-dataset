// R03 · Q7: rename top_count and top_percent
dataset = learnwithpg_lab
| top 3 agent_hostname top_count as events, top_percent as share
