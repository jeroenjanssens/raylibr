raw_file <- tempfile(fileext = ".raw")
writeBin(as.raw(rep(c(255L, 0L, 0L, 255L), 4L)), raw_file)  # 4 red RGBA pixels
img <- load_image_raw(raw_file, 2L, 2L, 7L, 0L)             # 7 = R8G8B8A8
unlink(raw_file)
unload_image(img)
