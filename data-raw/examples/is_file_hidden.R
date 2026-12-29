f <- file.path(tempdir(), "visible.txt")
writeLines("hello", f)
is_file_hidden(f)
unlink(f)
