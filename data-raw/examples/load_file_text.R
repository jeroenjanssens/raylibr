f <- tempfile()
writeLines("hello raylib", f)
load_file_text(f)
unlink(f)
