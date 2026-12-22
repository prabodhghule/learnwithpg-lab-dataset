// R05 · Q9: replace, string_count and the trims ignore case by default (tested in a tenant; the docs say otherwise)
dataset = learnwithpg_lab
| filter event_id = 1001
| alter replaced = replace(agent_hostname, "ws-", "PC-"),
    counted = string_count(agent_hostname, "ws"),
    trimmed = ltrim(agent_hostname, "ws-")
| fields agent_hostname, replaced, counted, trimmed
