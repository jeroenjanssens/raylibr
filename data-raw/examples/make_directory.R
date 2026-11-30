d <- file.path(tempdir(), "my_new_dir")
make_directory(d)
directory_exists(d)
unlink(d, recursive = TRUE)
