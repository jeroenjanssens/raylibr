# examplesIf: has_display()
with_window({
  # The name depends on the keyboard layout
  print(get_key_name(key$a))
  print(get_key_name(key$slash))
  # Keys without a printable character have no name
  get_key_name(key$enter)
})
