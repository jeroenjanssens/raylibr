f <- tempfile()
save_file_text(f, "hello raylib")
readLines(f)
unlink(f)
