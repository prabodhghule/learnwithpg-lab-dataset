// R06 · Q5: extract, drop the rows without a match, then count
dataset = learnwithpg_lab
| alter user_folder = arrayindex(
    regextract(action_process_image_command_line, "Users\\([^\\]+)"), 0)
| filter user_folder != null
| comp count() as runs by user_folder
| sort desc runs, asc user_folder
