// Ep 5 · Q7: the finale: a brute-force check in one query (filter AFTER comp)
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE"
| comp count() as failures, count_distinct(actor_effective_username) as users,
       values(actor_effective_username) as usernames by action_remote_ip
| filter failures >= 5
