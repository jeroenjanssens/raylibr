# examplesIf: has_display()
with_window({
  gi <- get_glyph_info(get_font_default(), 65L)  # codepoint 65 = 'A'
  c(value = gi$value, advance_x = gi$advance_x)
})
