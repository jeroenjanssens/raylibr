# examplesIf: has_display()
shot_dir <- file.path(tempdir(), "rl_screenshot")
dir.create(shot_dir, showWarnings = FALSE)
old <- setwd(shot_dir)
with_window({
  take_screenshot("screen.png")
})
setwd(old)
unlink(shot_dir, recursive = TRUE)
