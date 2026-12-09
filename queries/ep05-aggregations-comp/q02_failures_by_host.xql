// Ep 5 · Q2: failed logins per machine
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE"
| comp count() as failures by agent_hostname
| sort desc failures
