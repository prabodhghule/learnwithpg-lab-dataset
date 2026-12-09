// Ep 2 · Q2: != (not equal)... and the null trap
dataset = learnwithpg_lab
| filter actor_process_image_name != "explorer.exe"
| fields event_id, event_type, actor_process_image_name
