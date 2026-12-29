# Changelog

## raylibr (development version)

- raylibr now bundles Raylib 6.2 (it was 6.0).

- New functions from Raylib 6.2:
  [`draw_circle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_lines_ex.md),
  [`draw_circle_sector_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_sector_lines_ex.md),
  [`draw_ellipse_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_ellipse_lines_ex.md),
  [`draw_ring_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_ring_lines_ex.md)
  and
  [`draw_triangle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_lines_ex.md)
  draw outlines with a given thickness,
  [`draw_triangle_gradient()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_gradient.md)
  draws a triangle with a color per corner,
  [`load_render_texture_ex()`](https://raylibr.jeroenjanssens.com/reference/load_render_texture_ex.md)
  loads a render texture with a given pixel format, and
  [`is_file_hidden()`](https://raylibr.jeroenjanssens.com/reference/is_file_hidden.md),
  [`is_path_absolute()`](https://raylibr.jeroenjanssens.com/reference/is_path_absolute.md)
  and
  [`is_path_directory()`](https://raylibr.jeroenjanssens.com/reference/is_path_directory.md)
  test paths.

- 53 new functions change an image in memory, before it becomes a
  texture. They resize, crop, rotate, flip, blur or recolor it, such as
  [`image_resize()`](https://raylibr.jeroenjanssens.com/reference/image_resize.md),
  [`image_crop()`](https://raylibr.jeroenjanssens.com/reference/image_crop.md)
  and
  [`image_color_tint()`](https://raylibr.jeroenjanssens.com/reference/image_color_tint.md),
  or draw shapes, text and other images on it, such as
  [`image_draw_circle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle.md)
  and
  [`image_draw_text()`](https://raylibr.jeroenjanssens.com/reference/image_draw_text.md).
  All of them change the image itself and return it invisibly, so they
  can be used in a pipe. Use
  [`image_copy()`](https://raylibr.jeroenjanssens.com/reference/image_copy.md)
  first to keep the original.

- [`image_draw_line_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line_ex.md)
  and
  [`image_draw_triangle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle.md)
  are now vectorized.

- The size and format of an image can be read with `$`: `img$width`,
  `img$height`, `img$mipmaps` and `img$format`.

- Printing an image now shows its transparency.

- [`image_text_ex()`](https://raylibr.jeroenjanssens.com/reference/image_text_ex.md)
  no longer crashes R when the text becomes less than a pixel wide or
  has a negative width.

- [`get_spline_point_bezier_quad()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_bezier_quad.md)
  is deprecated, because Raylib renamed it. Use
  [`get_spline_point_bezier_quadratic()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_bezier_quadratic.md)
  instead.

- [`draw_rectangle_rounded_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_rounded_lines_ex.md)
  now draws the outline inside the rectangle, like
  [`draw_rectangle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_lines_ex.md).
  It used to draw it around the rectangle. Use a negative `line_thick`
  for that.

- Raylib 6.2 renamed or reordered the parameters of some functions, such
  as
  [`draw_texture_pro()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_pro.md)
  and
  [`draw_capsule()`](https://raylibr.jeroenjanssens.com/reference/draw_capsule.md).
  In raylibr, their arguments keep the same names and order, so existing
  code doesn’t need to change.

## raylibr 6.0.8

- The package’s compiled routines can now only be called through their
  registered symbols (`R_forceSymbols()`), as CRAN’s checks ask for.

- [`raylibr_resource()`](https://raylibr.jeroenjanssens.com/reference/raylibr_resource.md)
  now tries a download three times before it gives up, and its error
  message says why the download failed.

- [`text_insert()`](https://raylibr.jeroenjanssens.com/reference/text_insert.md)
  and
  [`text_insert_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_insert_alloc.md)
  no longer lose the text after `position` and read outside the text
  (found by CRAN’s valgrind check).
  [`text_subtext()`](https://raylibr.jeroenjanssens.com/reference/text_subtext.md),
  [`text_remove_spaces()`](https://raylibr.jeroenjanssens.com/reference/text_remove_spaces.md),
  [`text_replace_between()`](https://raylibr.jeroenjanssens.com/reference/text_replace_between.md),
  [`text_to_pascal()`](https://raylibr.jeroenjanssens.com/reference/text_to_pascal.md)
  and
  [`text_to_camel()`](https://raylibr.jeroenjanssens.com/reference/text_to_camel.md)
  no longer access memory outside the text or their buffer. These are
  bugs in Raylib 6.0 that have been fixed in its development version.

- [`load_file_text()`](https://raylibr.jeroenjanssens.com/reference/load_file_text.md),
  [`text_insert_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_insert_alloc.md),
  [`text_replace_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_replace_alloc.md)
  and
  [`text_replace_between_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_replace_between_alloc.md)
  no longer leak memory, and the examples unload the images they create.

## raylibr 6.0.7

CRAN release: 2026-12-25

- New
  [`with_window()`](https://raylibr.jeroenjanssens.com/reference/with_window.md)
  runs code with a hidden window, for functions that need an OpenGL
  context but don’t draw, such as those that load textures, fonts,
  shaders and meshes.

- [`has_display()`](https://raylibr.jeroenjanssens.com/reference/has_display.md)
  is now exported. It reports whether raylibr may open a window, and the
  examples use it to decide whether to run.

- [`raylibr_screenshot()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot.md)
  and
  [`raylibr_screenshot_3d()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot_3d.md)
  now use the open window if there is one, so resources created in
  [`with_window()`](https://raylibr.jeroenjanssens.com/reference/with_window.md)
  can be drawn.

- Every example can now be run. Examples that open a window or an audio
  device run when
  [`has_display()`](https://raylibr.jeroenjanssens.com/reference/has_display.md)
  is `TRUE`; examples that would disturb the desktop (opening a browser,
  using the clipboard, going fullscreen, moving the mouse pointer) only
  run in interactive sessions. The examples use generated images and
  meshes, temporary files, and a short sound in `inst/extdata/beep.wav`
  instead of placeholder file names.

- Every help page now describes the return value: its type or class and
  what it means. Functions that return nothing say so.

- [`wait_time()`](https://raylibr.jeroenjanssens.com/reference/wait_time.md)
  now gives an error without a window. Before, it never returned,
  because raylib’s timer starts when the window opens.

- [`file_move()`](https://raylibr.jeroenjanssens.com/reference/file_move.md)
  now removes the source file and returns 0 on success, and
  [`file_copy()`](https://raylibr.jeroenjanssens.com/reference/file_copy.md)
  returns 0 on success and -1 on failure. Before, raylib’s `FileCopy()`
  returned 1 on success, so
  [`file_move()`](https://raylibr.jeroenjanssens.com/reference/file_move.md)
  copied the file but kept the source and returned -1.

- [`seek_music_stream()`](https://raylibr.jeroenjanssens.com/reference/seek_music_stream.md)
  and
  [`load_sound_alias()`](https://raylibr.jeroenjanssens.com/reference/load_sound_alias.md)
  no longer crash R on a machine without an audio device. raylib then
  creates no stream buffer, and these two functions used it without
  checking.

- On Linux, an R session can now open more than 200 windows. GLFW
  unloaded and reloaded libGL with every window, and with Mesa, GLX
  found no framebuffer configurations after 200 of those cycles.

- [`get_fps()`](https://raylibr.jeroenjanssens.com/reference/get_fps.md)
  and
  [`get_key_name()`](https://raylibr.jeroenjanssens.com/reference/get_key_name.md)
  now give an error without a window. Before, they returned meaningless
  values and GLFW logged an error.

- Removed functions that could not be used from R:
  `update_model_animation()`, `update_model_animation_ex()` and
  `is_model_animation_valid()` (there is no way to load model
  animations), `load_vr_stereo_config()`, `unload_vr_stereo_config()`,
  `begin_vr_stereo_mode()` and `end_vr_stereo_mode()` (there is no way
  to create a VR device description), and
  `start_automation_event_recording()`,
  `stop_automation_event_recording()` and
  `set_automation_event_base_frame()` (recording without an event list,
  which can’t be set from R, crashed R), and `rl_gl_init()` and
  `rl_gl_close()`
  ([`init_window()`](https://raylibr.jeroenjanssens.com/reference/init_window.md)
  and
  [`close_window()`](https://raylibr.jeroenjanssens.com/reference/close_window.md)
  call them, and calling them again breaks the window’s OpenGL state).

- The Tetris demo and the music example in the audio guide keep their
  state in an environment instead of assigning with `<<-`.

- The title in DESCRIPTION no longer starts with “R”, and raylib is
  spelled in lowercase, as the library spells itself.

## raylibr 6.0.6

- The “See also” section of each help page now lists the other topics in
  the same section of the reference index on the website, so every topic
  is in exactly one group. Before, functions were grouped by the words
  in their names (such as “get functions” or “ex functions”). The rlgl
  functions have no list.

- These lists are no longer included in the PDF manual, which was too
  large for R CMD check to build on Linux. They are still shown in HTML
  and text help and on the website.

## raylibr 6.0.5

- The website moved to <https://raylibr.jeroenjanssens.com/>;
  DESCRIPTION and the package help page now point there.

## raylibr 6.0.4

- On Linux, installation now checks for the X11 and OpenGL development
  headers the bundled raylib needs, and if any are missing stops with a
  message listing them and the packages to install. `SystemRequirements`
  lists the libraries.

- The webR demos on the website failed with “resolved is not a function”
  in 6.0.3, because the webR build left out the code that routes
  raylib’s log through R. They work again.

- raygui no longer asks for a huge allocation when a style file has a
  corrupt (negative) glyph count, which also removes a compiler warning
  with gcc 16.

## raylibr 6.0.3

### Changes

- The demo assets (textures, fonts, sounds, shaders and the 3D model)
  are no longer installed with the package, which keeps it under CRAN’s
  size limit.
  [`raylibr_resource()`](https://raylibr.jeroenjanssens.com/reference/raylibr_resource.md)
  downloads them on first use into a cache directory
  (`tools::R_user_dir("raylibr", "cache")`), or reads them from the
  directory in the `RAYLIBR_ASSETS` environment variable. Passing a
  directory, such as `raylibr_resource("model")`, gives all files in it.

- Raylib’s log messages now go through R’s console, like
  [`message()`](https://rdrr.io/r/base/message.html), instead of being
  printed directly to the terminal, and only warnings and errors are
  shown by default. Use `set_trace_log_level(log_level$info)` to see all
  messages.

- Examples and the guides’ code only open a window in interactive
  sessions or when the environment variable `RAYLIBR_GL` is `"true"`, so
  R CMD check on a machine without a display no longer tries to. Many
  more examples of functions that need no window now run.

- The bundled raylib is rebuilt from the official 6.0 release without
  the parts raylibr doesn’t use, and is compiled with R’s compiler and
  flags. All bundled libraries and their authors are now credited in
  `DESCRIPTION` and `inst/COPYRIGHTS`.

### Bug fixes

- [`gen_image_checked()`](https://raylibr.jeroenjanssens.com/reference/gen_image_checked.md)
  now requires `checks_x` and `checks_y` to be positive. Zero crashed R
  with a floating point exception (integer division by zero) on Intel
  and AMD processors.

- Functions that need an open window (drawing, `begin_*()`/`end_*()`,
  loading textures, shaders, fonts and models, raygui controls, and
  rlgl) now stop with an error such as
  “[`draw_circle()`](https://raylibr.jeroenjanssens.com/reference/draw_circle.md)
  needs an open window” instead of crashing R when no window is open.

- raygui now uses the font of the current window. It kept the font of
  the first window opened in a session, whose data is freed when that
  window closes, so raygui text could disappear, text measurements could
  return garbage, and R could crash after opening several windows.

- [`gui_scroll_panel()`](https://raylibr.jeroenjanssens.com/reference/gui_scroll_panel.md)
  now returns `view` as a rectangle, so `view$x` works and `view` can be
  passed back in on the next frame. It was a plain numeric vector with
  class `"raylibr_rectangle"`. `scroll` and `view` are now checked like
  the other arguments.

- [`is_color()`](https://raylibr.jeroenjanssens.com/reference/is_color.md)
  now returns `TRUE` or `FALSE` for every input. It raised an error for
  lists with `r`, `g`, `b` and `a`, returned `NA` for `NA` and unnamed
  lists, and accepted fractional and out-of-range numbers such as `42.5`
  and `2^32` as packed RGBA values.

- raylibr’s methods for its struct classes (`$`, `[[`,
  [`print()`](https://rdrr.io/r/base/print.html), and so on) now leave
  objects from other packages alone when they share a class name. For
  example, printing colorspace colors failed with “Incompatible color
  provided” while raylibr was loaded.

## raylibr 6.0.2

### Breaking changes

- [`transform()`](https://rdrr.io/r/base/transform.html) is now
  [`raylib_transform()`](https://raylibr.jeroenjanssens.com/reference/raylib_transform.md),
  its objects have class `"raylib_transform"`, and `is_transform()` is
  now
  [`is_raylib_transform()`](https://raylibr.jeroenjanssens.com/reference/is_raylib_transform.md).
  The old name masked
  [`base::transform()`](https://rdrr.io/r/base/transform.html) every
  time raylibr was attached, and the shared `"transform"` class made
  raylibr’s methods take over the `"transform"` objects from the scales
  package, which broke ggplot2 plots that use scale transformations such
  as `scale_x_log10()`. The Raylib struct itself is still called
  `Transform`.

- [`raylibr_screenshot()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot.md)
  and
  [`raylibr_screenshot_3d()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot_3d.md)
  now default to a 640x480 window (was 400x300).

### New features

- [`export_html()`](https://raylibr.jeroenjanssens.com/reference/export_html.md)
  turns a raylibr script into a standalone webR page that runs in the
  browser.

- New Tetris demo (`demo("tetris", package = "raylibr")`), also playable
  in the browser from the website.

### Improvements

- [`raylibr_screenshot()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot.md)
  and
  [`raylibr_screenshot_3d()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot_3d.md)
  capture at full pixel density on HiDPI displays, so images in R
  Markdown and on the website are sharp. In knitr output they are shown
  at their logical size, centered and without a caption.

- The User Guide snippets show only the relevant drawing code, and the
  Shaders guide has examples of several post-processing shaders.

### Bug fixes

- [`load_shader_from_memory()`](https://raylibr.jeroenjanssens.com/reference/load_shader_from_memory.md)
  with `""` for the vertex shader now uses Raylib’s default vertex
  shader instead of silently falling back to the default shader, and
  `load_shader("", ...)` no longer logs a file-open warning.

- In HiDPI windows, drawing inside
  [`begin_mode_2d()`](https://raylibr.jeroenjanssens.com/reference/begin_mode_2d.md)
  now uses the correct scale.

- Window flags set by
  [`set_config_flags()`](https://raylibr.jeroenjanssens.com/reference/set_config_flags.md)
  (for example by
  [`raylibr_screenshot()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot.md),
  which opens a hidden window) no longer carry over to windows opened
  later in the same session.

- raygui text no longer disappears in screenshots taken after the first
  one in a session.

- The Images & Textures guide examples rendered as black images because
  textures were unloaded before the frame was drawn.
