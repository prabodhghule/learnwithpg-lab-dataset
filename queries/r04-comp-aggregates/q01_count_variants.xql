// R04 · Q1: count() counts rows; count(field) skips nulls; count_distinct counts different values
dataset = learnwithpg_lab
| comp count() as all_rows, count(dst_domain) as with_domain,
       count_distinct(dst_domain) as domains
