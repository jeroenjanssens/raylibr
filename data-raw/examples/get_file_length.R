f <- tempfile()
writeLines("hello", f)
get_file_length(f)
unlink(f)
