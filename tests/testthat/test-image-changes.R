# The functions that change an image in place

rgba <- function(img, x, y) {
  color <- get_image_color(img, x, y)
  as.integer(c(color$r, color$g, color$b, color$a))
}
image_size <- function(img) {
  c(img$width, img$height)
}
red <- c(255L, 0L, 0L, 255L)
blue <- c(0L, 0L, 255L, 255L)
white <- c(255L, 255L, 255L, 255L)

# A red image with a blue pixel in the top left
corner <- function(width = 8L, height = 4L) {
  img <- gen_image_color(width, height, "red")
  image_draw_pixel(img, 0L, 0L, "blue")
}

test_that("functions change the image itself and return it invisibly", {
  img <- gen_image_color(4L, 4L, "white")
  expect_invisible(out <- image_draw_pixel(img, 1L, 2L, "red"))
  expect_identical(out, img)
  expect_equal(rgba(img, 1L, 2L), red)
  expect_equal(rgba(img, 2L, 1L), white)

  copy <- image_copy(img)
  image_clear_background(img, "blue")
  expect_equal(rgba(img, 1L, 2L), blue)
  expect_equal(rgba(copy, 1L, 2L), red)
  unload_image(img)
  unload_image(copy)
})

test_that("the properties of an image can be read, not set", {
  img <- gen_image_color(16L, 8L, "red")
  expect_equal(c(img$width, img[["height"]], img$mipmaps, img$format), c(16, 8, 1, 7))
  image_mipmaps(img)
  image_format(img, 4L)
  expect_equal(c(img$mipmaps, img$format), c(5, 4))
  expect_error(img$size, "no property size")
  expect_error(img$width <- 5L, "can't be set")
  unload_image(img)
  # Objects of class image from other packages
  other <- structure(list(width = 3), class = "image")
  expect_equal(other$width, 3)
  other$width <- 4
  expect_equal(other[["width"]], 4)
})

test_that("functions can be chained", {
  img <- gen_image_color(10L, 10L, "white") |>
    image_resize(20L, 30L) |>
    image_draw_rectangle(0L, 0L, 5L, 5L, "red") |>
    image_flip_horizontal()
  expect_equal(image_size(img), c(20, 30))
  expect_equal(rgba(img, 19L, 0L), red)
  expect_equal(rgba(img, 0L, 0L), white)
  unload_image(img)
})

test_that("sizes change as expected", {
  size <- function(f, ...) {
    img <- corner(20L, 10L)
    on.exit(unload_image(img))
    f(img, ...)
    image_size(img)
  }
  expect_equal(size(image_resize, 7L, 9L), c(7, 9))
  expect_equal(size(image_resize_nn, 7L, 9L), c(7, 9))
  expect_equal(size(image_resize_canvas, 30L, 30L, -5L, 5L, "white"), c(30, 30))
  expect_equal(size(image_to_pot, "white"), c(32, 16))
  expect_equal(size(image_crop, rectangle(2, 3, 5, 6)), c(5, 6))
  expect_equal(size(image_crop, rectangle(-5, -5, 8, 100)), c(3, 10))
  expect_equal(size(image_rotate_cw), c(10, 20))
  expect_equal(size(image_rotate_ccw), c(10, 20))
  expect_equal(size(image_flip_vertical), c(20, 10))
})

test_that("a screenshot loses its display size when its size changes", {
  img <- corner()
  attr(img, "display_size") <- c(8L, 4L)
  expect_equal(attr(image_flip_vertical(img), "display_size"), c(8L, 4L))
  expect_null(attr(image_resize(img, 5L, 5L), "display_size"))
  unload_image(img)
})

test_that("printing an image keeps its transparency", {
  img <- gen_image_color(1L, 1L, color(255, 0, 0, 128))
  expect_equal(raylibr:::image_to_raster_(img)[1, 1], "#FF000080")
  unload_image(img)
})

test_that("flipping, rotating and cropping move the pixels", {
  at <- function(f, ..., x, y) {
    img <- corner()
    on.exit(unload_image(img))
    f(img, ...)
    rgba(img, x, y)
  }
  expect_equal(at(image_flip_horizontal, x = 7L, y = 0L), blue)
  expect_equal(at(image_flip_vertical, x = 0L, y = 3L), blue)
  expect_equal(at(image_rotate_cw, x = 3L, y = 0L), blue)
  expect_equal(at(image_rotate_ccw, x = 0L, y = 7L), blue)
  expect_equal(at(image_crop, rectangle(0.5, 0, 2, 2), x = 0L, y = 0L), blue)
  expect_equal(at(image_resize_canvas, 20L, 20L, 3L, 4L, "white", x = 3L, y = 4L), blue)
  expect_equal(at(image_resize_canvas, 20L, 20L, 3L, 4L, "white", x = 2L, y = 4L), white)
})

test_that("image_resize_nn() copies the nearest pixel", {
  img <- gen_image_color(3L, 1L, "red")
  image_draw_pixel(img, 2L, 0L, "blue")
  image_resize_nn(img, 3000L, 2L)
  expect_equal(rgba(img, 1999L, 1L), red)
  expect_equal(rgba(img, 2000L, 1L), blue)
  expect_equal(rgba(img, 2999L, 1L), blue)
  unload_image(img)
})

test_that("colors change as expected", {
  img <- gen_image_color(2L, 2L, "red")
  expect_equal(rgba(image_color_invert(img), 0L, 0L), c(0L, 255L, 255L, 255L))
  expect_equal(rgba(image_color_replace(img, "cyan", "blue"), 0L, 0L), blue)
  expect_equal(rgba(image_color_tint(img, "red"), 0L, 0L), c(0L, 0L, 0L, 255L))
  expect_equal(rgba(image_color_brightness(img, 10L), 0L, 0L), c(10L, 10L, 10L, 255L))
  unload_image(img)
})

test_that("image_alpha_mask() uses the mask as alpha", {
  img <- gen_image_color(2L, 1L, "red")
  mask <- gen_image_color(2L, 1L, "black")
  image_draw_pixel(mask, 1L, 0L, "white")
  image_alpha_mask(img, mask)
  expect_equal(rgba(img, 0L, 0L), c(255L, 0L, 0L, 0L))
  expect_equal(rgba(img, 1L, 0L), red)
  unload_image(img)
  unload_image(mask)
})

test_that("image_kernel_convolution() reads the kernel by row", {
  img <- gen_image_color(5L, 5L, "black")
  image_draw_pixel(img, 2L, 2L, "white")
  # Each pixel becomes the pixel to its left
  image_kernel_convolution(img, rbind(c(0, 0, 0), c(1, 0, 0), c(0, 0, 0)))
  expect_equal(rgba(img, 3L, 2L), white)
  expect_equal(rgba(img, 2L, 2L), c(0L, 0L, 0L, 255L))
  expect_error(image_kernel_convolution(img, matrix(1, 2, 3)), "square")
  expect_error(image_kernel_convolution(img, matrix(1, 0, 0)), "square")
  expect_error(image_kernel_convolution(img, matrix(NA_real_, 1, 1)), "between")
  unload_image(img)
})

test_that("drawing is vectorized, on the same image", {
  img <- gen_image_color(10L, 10L, "white")
  out <- image_draw_pixel(img, 0:2, 5L, c("red", "blue"))
  expect_identical(out, img)
  expect_equal(rgba(img, 0L, 5L), red)
  expect_equal(rgba(img, 1L, 5L), blue)
  expect_equal(rgba(img, 2L, 5L), red)
  image_draw_rectangle_v(img, rbind(c(0, 0), c(8, 8)), c(2, 2), "blue")
  expect_equal(rgba(img, 1L, 1L), blue)
  expect_equal(rgba(img, 9L, 9L), blue)
  expect_error(image_draw_pixel(img, c(1, NA), 1L, "red"), "between")
  expect_error(image_draw_pixel("a", 1:2, 1L, "red"), "must be an image")
  unload_image(img)
})

test_that("lists of points are drawn", {
  img <- gen_image_color(20L, 20L, "white")
  image_draw_line_strip(img, rbind(c(0, 0), c(10, 0), c(10, 10)), "red")
  expect_equal(rgba(img, 5L, 0L), red)
  expect_equal(rgba(img, 10L, 5L), red)
  image_draw_triangle_fan(img, rbind(c(0, 0), c(0, 19), c(19, 19), c(19, 0)), "blue")
  expect_equal(rgba(img, 5L, 10L), blue)
  image_draw_triangle_strip(img, rbind(c(0, 0), c(0, 19), c(19, 0), c(19, 19)), "red")
  expect_equal(rgba(img, 5L, 10L), red)
  expect_error(image_draw_line_strip(img, 1:4, "red"), "matrix with 2 columns")
  expect_error(image_draw_line_strip(img, matrix(1, 2, 3), "red"), "matrix with 2 columns")
  # Too few points: nothing to draw
  expect_no_error(image_draw_line_strip(img, matrix(numeric(0), 0, 2), "red"))
  expect_no_error(image_draw_triangle_fan(img, matrix(1, 1, 2), "red"))
  unload_image(img)
})

test_that("images are drawn on images, also partly outside", {
  img <- gen_image_color(10L, 10L, "white")
  src <- corner(4L, 4L)
  image_draw_image(img, src, 3L, 3L, "white")
  expect_equal(rgba(img, 3L, 3L), blue)
  expect_equal(rgba(img, 6L, 6L), red)
  expect_equal(rgba(img, 7L, 7L), white)
  image_clear_background(img, "white")
  image_draw_image(img, src, c(-2L, 9L, 100L, -100L), c(-2L, 9L, 0L, 0L), "white")
  expect_equal(rgba(img, 1L, 1L), red)
  expect_equal(rgba(img, 9L, 9L), blue)
  expect_equal(rgba(img, 5L, 5L), white)
  image_draw_image_pro(img, src, rectangle(2, 2, 1, 1), rectangle(4, 4, 3, 3), c(0, 0), 0, "white")
  expect_equal(rgba(img, 5L, 5L), red)
  # Outside the source image: nothing to draw
  image_draw_image_rec(img, src, rectangle(50, 50, 2, 2), c(8, 0), "white")
  expect_equal(rgba(img, 8L, 0L), white)
  expect_error(image_draw_image_rec(img, src, rectangle(0, 0, 0, 2), c(0, 0), "white"), "at least 1")
  unload_image(img)
  unload_image(src)
})

test_that("arguments that would crash Raylib give an error", {
  img <- corner()
  expect_error(image_resize(img, 0L, 5L), "at least 1|positive")
  expect_error(image_resize_nn(img, 5L, -1L), "at least 1|positive")
  expect_error(image_resize(img, 100000L, 100000L), "too large")
  expect_error(image_resize(img, NA_integer_, 5L))
  expect_error(image_resize_canvas(img, 5L, 5L, 5L, 0L, "red"), "offset_x")
  expect_error(image_resize_canvas(img, 5L, 5L, -8L, 0L, "red"), "offset_x")
  expect_error(image_crop(img, rectangle(8, 0, 5, 5)), "part of the image")
  expect_error(image_crop(img, rectangle(0, 0, -5, 5)), "part of the image")
  expect_error(image_crop(img, rectangle(0, 0, NaN, 5)), "between")
  expect_error(image_format(img, 0L), "uncompressed")
  expect_error(image_format(img, 14L), "uncompressed")
  expect_error(image_blur_gaussian(img, 5L), "blur_size")
  expect_error(image_blur_gaussian(img, -1L), "blur_size")
  expect_error(image_dither(img, 3L, 3L, 2L, 0L), "bits")
  expect_error(image_draw_circle(img, 0L, 0L, 2e9, "red"), "between")
  expect_error(image_crop("a", rectangle(0, 0, 1, 1)), "must be an image")
  # The image is still fine
  expect_equal(image_size(img), c(8, 4))
  expect_equal(rgba(img, 0L, 0L), blue)
  unload_image(img)
})

test_that("mipmaps are kept or dropped, and formats change", {
  skip_if_no_gl()
  with_window({
    img <- gen_image_color(16L, 8L, "red")
    texture <- function() {
      tex <- load_texture_from_image(img)
      on.exit(unload_texture(tex))
      c(tex$mipmaps, tex$format)
    }
    expect_equal(texture(), c(1, 7))
    image_mipmaps(img)
    expect_equal(texture(), c(5, 7))
    image_format(img, 4L)
    expect_equal(texture(), c(5, 4))
    image_flip_vertical(img)
    expect_equal(texture(), c(1, 4))
    unload_image(img)
  })
})

test_that("all functions work with every format, size and mask", {
  # Raylib warns about losing precision
  set_trace_log_level(5L)
  on.exit(set_trace_log_level(4L))
  small <- gen_image_checked(3L, 5L, 1L, 1L, "red", color(0, 0, 0, 0))
  for (format in 1:13) for (size in list(c(1L, 1L), c(1L, 9L), c(13L, 7L))) {
    base <- gen_image_checked(size[1], size[2], 2L, 2L, "blue", color(0, 0, 0, 0))
    image_format(base, format)
    mask <- image_copy(base)
    run <- function(f, ...) {
      img <- image_copy(base)
      f(img, ...)
      # Read all of the result
      copy <- image_copy(img)
      ok <- is_image_valid(copy) && !is.null(get_image_alpha_border(copy, 0.1))
      unload_image(copy)
      unload_image(img)
      expect_true(ok)
    }
    for (new in 1:13) run(image_format, new)
    for (f in list(image_alpha_premultiply, image_mipmaps, image_flip_vertical, image_flip_horizontal,
                   image_rotate_cw, image_rotate_ccw, image_color_invert, image_color_grayscale)) run(f)
    run(image_to_pot, "red")
    run(image_alpha_crop, 0.5)
    run(image_alpha_clear, "red", 0.5)
    run(image_alpha_mask, mask)
    run(image_blur_gaussian, min(size))
    run(image_kernel_convolution, matrix(1 / 16, 4, 4))
    run(image_dither, 5L, 6L, 5L, 0L)
    for (new in list(c(1L, 1L), c(40L, 3L))) {
      run(image_resize, new[1], new[2])
      run(image_resize_nn, new[1], new[2])
      run(image_resize_canvas, new[1], new[2], 0L, 0L, "red")
    }
    for (degrees in c(0L, 45L, 90L, 180L, -271L)) run(image_rotate, degrees)
    run(image_color_contrast, 50L)
    run(image_draw_circle, 0:2, 1L, c(-1L, 0L, 50L), "red")
    run(image_draw_line_ex, c(-9, -9), c(99, 50), 3L, "red")
    run(image_draw_triangle_gradient, c(-5, -5), c(0, 50), c(50, 0), "red", "blue", "white")
    run(image_draw_rectangle_rec, rectangle(0.5, 0.5, 99, 99), "red")
    run(image_draw_rectangle_lines_ex, rectangle(-1, -1, 9, 9), 3L, "red")
    run(image_draw_rectangle_pro, rectangle(0, 0, 9, 9), c(3, 3), 30, "red")
    run(image_draw_rectangle_gradient_ex, rectangle(-1.5, 0, 9, 9), "red", "blue", "red", "blue")
    run(image_draw_circle_gradient, c(0, 0), 5.5, "red", "blue")
    for (x in c(-2.5, -1, 0, 0.5, 6)) {
      run(image_draw_image_rec, small, rectangle(x, x, 3.5, 4), c(x, -x), "white")
      run(image_draw_image_pro, small, rectangle(x, 0, 3, 4), rectangle(-x, x, 5.5, 2.5), c(0, 0), 0, "white")
    }
    for (scale in c(-1, 0, 0.1, 3)) run(image_draw_image_ex, small, c(0.5, 1), 30, scale, "white")
    unload_image(base)
    unload_image(mask)
  }
  unload_image(small)
})

test_that("text is drawn on images", {
  img <- gen_image_color(60L, 30L, "white")
  on.exit(unload_image(img))
  expect_error(image_draw_text(img, "Hi", 0L, 0L, 10L, "red"), "window")
  skip_if_no_gl()
  with_window({
    font <- get_font_default()
    image_draw_text(img, "Hi", 0L, 0L, 20L, "red")
    expect_equal(rgba(img, 1L, 5L), red)
    for (text in c("", " ", "i", "a\nb", "H\u00e9")) for (size in c(1, 5, 40)) {
      expect_no_error(image_draw_text_ex(img, font, text, c(-3, 5), size, 1, "blue"))
      unload_image(image_text_ex(font, text, size, 1, "blue"))
    }
    expect_no_error(image_draw_text(img, "Outside", c(-500L, 500L), 0L, 20L, "red"))
    expect_error(image_draw_text_ex(img, font, "Hello", c(0, 0), 10, -100, "red"), "spacing")
    expect_error(image_text_ex(font, "Hello", 10, -100, "red"), "spacing")
    expect_error(image_draw_text(img, "Hi", 0L, 0L, 0L, "red"), "font_size|positive")
  })
})
