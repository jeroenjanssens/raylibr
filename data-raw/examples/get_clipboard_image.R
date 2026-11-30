# examplesIf: interactive() && has_display()
# Reading the clipboard requires an active user session; guarded accordingly.
with_window({
  img <- get_clipboard_image()
  if (is_image_valid(img)) {
    unload_image(img)
    TRUE
  } else {
    FALSE
  }
})
