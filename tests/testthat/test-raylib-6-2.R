# Changes in Raylib 6.2 that shouldn't change how existing R code works

test_that("renamed and reordered Raylib parameters keep their R names and order", {
  args <- function(f) names(formals(f))
  expect_equal(args(draw_texture_rec), c("texture", "source", "position", "tint"))
  expect_equal(args(draw_texture_pro), c("texture", "source", "dest", "origin", "rotation", "tint"))
  expect_equal(args(draw_texture_n_patch), c("texture", "n_patch_info", "dest", "origin", "rotation", "tint"))
  expect_equal(args(set_shapes_texture), c("texture", "source"))
  expect_equal(args(draw_billboard_rec)[3], "source")
  expect_equal(args(draw_billboard_pro)[3], "source")
  expect_equal(args(draw_cylinder)[5], "slices")
  expect_equal(args(draw_cylinder_wires)[5], "slices")
  expect_equal(args(draw_poly_lines_ex)[5], "line_thick")
  expect_equal(args(draw_rectangle_lines_ex)[2], "line_thick")
  expect_equal(args(draw_rectangle_rounded_lines_ex)[4], "line_thick")
  expect_equal(args(draw_rectangle_gradient_ex),
               c("rec", "top_left", "bottom_left", "bottom_right", "top_right"))
  capsule <- c("start_pos", "end_pos", "radius", "slices", "rings", "color")
  expect_equal(args(draw_capsule), capsule)
  expect_equal(args(draw_capsule_wires), capsule)
})

test_that("draw_capsule() passes slices and rings in the right order", {
  skip_if_no_gl()
  # Along the axis of the capsule, the slices are the corners of its outline:
  # 4 slices cover a square, many slices a circle, whatever the rings are
  covered <- function(slices, rings) {
    f <- tempfile(fileext = ".png")
    on.exit(unlink(f))
    with_window({
      rt <- load_render_texture(100L, 100L)
      begin_texture_mode(rt)
      clear_background("black")
      begin_mode_3d(camera_3d(c(0, 0, 10), c(0, 0, 0), c(0, 1, 0), 2.4, 1L))
      draw_capsule(c(0, 0, -1), c(0, 0, 1), 1, slices, rings, "white")
      end_mode_3d()
      end_texture_mode()
      img <- load_image_from_texture(rt$texture)
      unload_render_texture(rt)
      n <- sum(vapply(0:99, function(x) {
        sum(vapply(0:99, function(y) get_image_color(img, x, y)$r > 127, NA))
      }, 0))
      unload_image(img)
      n
    })
  }
  expect_lt(covered(4L, 32L), covered(32L, 4L) * 0.8)
})

test_that("change_directory() still returns TRUE or FALSE", {
  old <- getwd()
  on.exit(setwd(old))
  expect_true(change_directory(tempdir()))
  expect_false(change_directory(file.path(tempdir(), "does-not-exist")))
})

test_that("file_copy() and file_move() report a source that can't be read", {
  dir <- tempfile("files-")
  dir.create(dir)
  on.exit(unlink(dir, recursive = TRUE))
  from <- file.path(dir, "from.txt")
  to <- file.path(dir, "to.txt")
  expect_equal(file_copy(from, to), -1)
  expect_equal(file_move(from, to), -1)
  writeLines("hello", from)
  expect_equal(file_copy(from, to), 0)
  expect_equal(readLines(to), "hello")
  moved <- file.path(dir, "moved.txt")
  expect_equal(file_move(from, moved), 0)
  expect_false(file.exists(from))
  expect_equal(readLines(moved), "hello")
})

test_that("the path predicates of Raylib 6.2 work", {
  expect_true(is_path_absolute(normalizePath(tempdir(), winslash = "/")))
  expect_false(is_path_absolute("data/file.csv"))
  expect_true(is_path_directory(tempdir()))
  f <- tempfile()
  file.create(f)
  on.exit(unlink(f))
  expect_false(is_path_directory(f))
  expect_false(is_file_hidden(f))
})

test_that("load_render_texture_ex() uses the format and needs a window", {
  expect_error(load_render_texture_ex(8L, 8L, 7L), "window")
  skip_if_no_gl()
  with_window({
    rt <- load_render_texture_ex(32L, 16L, 7L)
    expect_equal(rt$texture$width, 32)
    expect_equal(rt$texture$height, 16)
    expect_equal(rt$texture$format, 7)
    unload_render_texture(rt)
  })
})
