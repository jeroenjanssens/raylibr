f <- tempfile()
writeLines("hello", f)
t <- get_file_mod_time(f)
t > 0L
unlink(f)
