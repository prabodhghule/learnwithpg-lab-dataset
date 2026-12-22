// R07 · Q6: text to numbers: what works, and what quietly becomes empty
dataset = learnwithpg_lab
| filter event_id = 1001
| alter whole = to_integer("42"), decimal_text = to_integer("1.5"),
    as_float = to_float("1.5"), rounded = to_integer(2.5),
    word = to_integer("abc")
| fields whole, decimal_text, as_float, rounded, word
