#' Set shader value
#'
#' Set shader uniform value.
#'
#' @param shader A shader.
#' @param loc_index An integer.
#' @param value A number or numerical vector of length 2, 3, or 4.
#'
#' @return No return value, called for the side effect of setting the
#'   uniform of `shader`.
#'
#' @eval .family_seealso("set_shader_value")
#'
#' @examplesIf has_display()
#' fs <- c(
#'   "#version 330",
#'   "in vec4 fragColor;",
#'   "out vec4 finalColor;",
#'   "uniform vec3 tint;",
#'   "void main() { finalColor = vec4(fragColor.rgb * tint, fragColor.a); }"
#' )
#' with_window({
#'   shader <- load_shader_from_memory("", paste(fs, collapse = "\n"))
#'   set_shader_value(shader, get_shader_location(shader, "tint"), c(1, 0.5, 0))
#'   img <- raylibr_screenshot(function() {
#'     begin_shader_mode(shader)
#'     draw_rectangle(100L, 100L, 200L, 150L, "white")
#'     end_shader_mode()
#'   })
#'   unload_shader(shader)
#'   img
#' })
#'
#' @export
set_shader_value <- function(shader, loc_index, value) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  if (!is_int(loc_index)) abort(paste0('`loc_index` must be an integer, not ', friendly_typeof(loc_index), '.'), call = NULL)

  if (is_float(value)) {
    set_shader_value_float_(shader, loc_index, value)
  } else if (is_vector_2(value)) {
    set_shader_value_vector_2_(shader, loc_index, value)
  } else if (is_vector_3(value)) {
    set_shader_value_vector_3_(shader, loc_index, value)
  } else if (is_vector_4(value)) {
    set_shader_value_vector_4_(shader, loc_index, value)
  } else {
    abort(paste0('`value` must be a number or a numerical vector of length 2, 3, or 4, not ', friendly_typeof(value), '.'), call = NULL)
  }
}


#' Load font ex
#'
#' Load font from file with extended parameters.
#'
#' @param file_name A string.
#' @param font_size An integer.
#'
#' @return An object of class `font` with the glyphs of the default character
#'   set rendered at `font_size` pixels, or the default font if the file
#'   could not be loaded. Free it with [unload_font()] when it is no longer
#'   needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Font LoadFontEx(const char *fileName, int fontSize, int *fontChars, int glyphCount);
#' ```
#'
#' @eval .family_seealso("load_font_ex")
#'
#' @examplesIf has_display()
#' \donttest{
#' # Downloads a font file from the raylibr repository the first time
#' font_file <- raylibr_resource("ShareTechMono-Regular.ttf")
#' with_window({
#'   font <- load_font_ex(font_file, 48L)
#'   img <- raylibr_screenshot(function() {
#'     draw_text_ex(font, "Share Tech Mono", c(40, 200), 48, 1, "white")
#'   })
#'   unload_font(font)
#'   img
#' })
#' }
#'
#' @export
load_font_ex <- function(file_name, font_size) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_int(font_size)) abort(paste0('`font_size` must be an integer, not ', friendly_typeof(font_size), '.'), call = NULL)
  load_font_ex_(file_name, font_size)
}

#' Raylib Version
#'
#' Get the version of the Raylib library that is being used.
#'
#' @return A single string: the version of the bundled raylib library, e.g.
#'   `"6.2"`.
#'
#' @examples
#' raylib_version()
#'
#' @eval .family_seealso("raylib_version")
#'
#' @export
raylib_version <- function() {
  raylib_version_()
}

#' Convert to color
#'
#' Convert a value to a color object. Accepts R color names (strings),
#' hex integers, lists with r/g/b/a components, or existing color objects.
#'
#' @param x A color name (string), hex integer, list, or color object.
#' @return A color: an object of class `color` with the red, green, blue and
#'   alpha components (integers from 0 to 255) as fields `r`, `g`, `b` and
#'   `a`.
#'
#' @examples
#' as_color("red")
#' as_color(list(r = 255, g = 0, b = 0, a = 255))
#'
#' @eval .family_seealso("as_color")
#'
#' @export
as_color <- function(x) {
  color_from_(x)
}

#' Check if running on web
#'
#' Returns TRUE when running under Emscripten/webR, FALSE otherwise.
#'
#' @return `TRUE` if R runs in the browser (webR), otherwise `FALSE`.
#'
#' @examples
#' is_web()
#'
#' @eval .family_seealso("is_web")
#'
#' @export
is_web <- function() {
  is_web_()
}

#' Evaluate JavaScript
#'
#' Evaluates JavaScript in the browser page when R runs in webR. On the
#' desktop it gives an error.
#'
#' @param script Character string of JavaScript to evaluate.
#' @return A single string: the result of the JavaScript expression,
#'   converted to a string.
#'
#' @examplesIf is_web()
#' eval_js("document.title")
#'
#' @eval .family_seealso("eval_js")
#'
#' @export
eval_js <- function(script) {
  eval_js_(script)
}

#' Run game loop
#'
#' Portable game loop that works on both desktop and web (webR/Emscripten).
#' On desktop, runs a standard while loop. On web, registers a callback with
#' \code{emscripten_set_main_loop} so the browser event loop stays responsive.
#'
#' @param update_fn A function called once per frame. Should contain
#'   \code{begin_drawing()}/\code{end_drawing()} calls.
#' @param init_fn Optional function called once before the loop starts.
#' @param cleanup_fn Optional function called after the loop ends
#'   (e.g., to call \code{close_window()}).
#'
#' @details
#' To keep state between frames, store it in an environment, as in the
#' example, rather than assigning to variables outside the functions.
#'
#' @return No return value, called for the side effect of running the game
#'   loop. On the desktop it returns when the window is closed; on the web it
#'   returns immediately and the browser calls `update_fn` once per frame.
#'
#' @examplesIf interactive() && has_display()
#' # Opens a window; close it to end the loop
#' state <- new.env()
#' state$x <- 0
#' run_game_loop(
#'   init_fn = function() {
#'     init_window(800L, 450L, "Game")
#'     set_target_fps(60L)
#'   },
#'   update_fn = function() {
#'     state$x <- (state$x + 4) %% 800
#'     begin_drawing()
#'     clear_background("white")
#'     draw_circle(as.integer(state$x), 225L, 40, "red")
#'     end_drawing()
#'   },
#'   cleanup_fn = function() close_window()
#' )
#'
#' @eval .family_seealso("run_game_loop")
#'
#' @export
run_game_loop <- function(update_fn, init_fn = NULL, cleanup_fn = NULL) {
  if (!is.null(init_fn)) init_fn()
  if (is_web()) {
    set_main_loop_callback_(update_fn, cleanup_fn)
  } else {
    while (!window_should_close()) {
      update_fn()
    }
    if (!is.null(cleanup_fn)) cleanup_fn()
  }
  invisible()
}

#' Get the path to a demo resource
#'
#' The demos use textures, fonts, sounds, shaders and a 3D model that are
#' not part of the installed package, to keep it small. The first time a
#' resource is needed it is downloaded from the raylibr GitHub repository
#' into a cache directory (see [tools::R_user_dir()]), and later calls use
#' the cached copy.
#'
#' Resources are looked up in this order:
#'
#' 1. The package's `demo_resources` directory, which the webR build
#'    includes.
#' 2. The directory in the `RAYLIBR_ASSETS` environment variable, if set,
#'    e.g. the `assets` directory of a raylibr checkout.
#' 3. The cache, downloading the resource first if needed.
#'
#' @param name Path of a resource relative to the resource directory, e.g.
#'   `"space.png"` or `"model/grayscale.fs"`. A directory such as
#'   `"beatbox-samples"` gives all resources in it.
#' @return A single string: the full path to the resource file or directory.
#'
#' @examplesIf interactive()
#' texture_file <- raylibr_resource("space.png")
#' shader_dir <- raylibr_resource("model")
#' list.files(shader_dir)
#'
#' @eval .family_seealso("raylibr_resource")
#'
#' @export
raylibr_resource <- function(name) {
  if (!is_const_char_pointer(name)) abort(paste0('`name` must be a string, not ', friendly_typeof(name), '.'), call = NULL)

  bundled <- system.file("demo_resources", name, package = "raylibr")
  if (nzchar(bundled)) return(bundled)

  local_dir <- Sys.getenv("RAYLIBR_ASSETS")
  if (nzchar(local_dir)) {
    path <- file.path(local_dir, name)
    if (!file.exists(path)) abort(paste0('Resource "', name, '" not found in RAYLIBR_ASSETS (', local_dir, ').'), call = NULL)
    return(path)
  }

  manifest <- readLines(system.file("assets.txt", package = "raylibr"))
  name <- sub("/+$", "", name)
  files <- manifest[manifest == name | startsWith(manifest, paste0(name, "/"))]
  if (length(files) == 0) abort(paste0('"', name, '" is not a raylibr resource.'), call = NULL)

  version <- as.character(utils::packageVersion("raylibr"))
  # Development versions (four components) use the main branch
  ref <- if (length(strsplit(version, ".", fixed = TRUE)[[1]]) > 3) "main" else paste0("v", version)
  cache <- file.path(tools::R_user_dir("raylibr", "cache"), "assets", ref)
  missing <- files[!file.exists(file.path(cache, files))]
  if (length(missing) > 0) {
    message("Downloading ", length(missing), " raylibr resource file(s) to ", cache)
    # Fall back to main, e.g. for a version installed from GitHub before its tag exists
    github <- "https://raw.githubusercontent.com/jeroenjanssens/raylibr/"
    base_urls <- getOption("raylibr.assets_url", unique(paste0(github, c(ref, "main"), "/assets/")))
    for (f in missing) {
      dest <- file.path(cache, f)
      dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
      # Try every URL, and retry a few times with a growing pause: downloads
      # from GitHub fail now and then, for example when it limits requests
      ok <- FALSE
      problem <- NULL
      for (attempt in 1:3) {
        if (attempt > 1) Sys.sleep(2^(attempt - 1))
        for (base_url in base_urls) {
          ok <- tryCatch(utils::download.file(paste0(base_url, f), dest, mode = "wb", quiet = TRUE) == 0,
                         error = function(e) { problem <<- conditionMessage(e); FALSE },
                         warning = function(w) { problem <<- conditionMessage(w); FALSE })
          if (ok) break
        }
        if (ok) break
      }
      if (!ok) {
        unlink(dest)
        abort(paste0('Could not download raylibr resource "', f, '" from ', base_urls[1],
                     ' after 3 attempts', if (!is.null(problem)) paste0(" (", problem, ")"),
                     '. Check your internet connection, or set RAYLIBR_ASSETS to a ',
                     'folder with the resource files.'), call = NULL)
      }
    }
  }
  file.path(cache, name)
}

#' Check whether raylibr may open a window
#'
#' Reports whether a window, and with it an OpenGL context, can be opened
#' in the current session. The examples in this package use it to decide
#' whether to run code that opens a window or an audio device.
#'
#' The environment variable `RAYLIBR_GL` takes precedence: `"true"` gives
#' `TRUE` and `"false"` gives `FALSE`. Otherwise, non-interactive sessions,
#' such as `R CMD check`, give `FALSE`, and interactive sessions give `TRUE`,
#' except on Linux without a `DISPLAY`.
#'
#' @return A single logical: `TRUE` if raylibr may open a window in this
#'   session, `FALSE` otherwise.
#'
#' @examples
#' has_display()
#'
#' @eval .family_seealso("has_display")
#'
#' @export
has_display <- function() {
  gl <- tolower(Sys.getenv("RAYLIBR_GL"))
  if (gl == "true") return(TRUE)
  if (gl == "false") return(FALSE)
  if (!interactive()) return(FALSE)
  if (Sys.info()[["sysname"]] == "Linux") return(nzchar(Sys.getenv("DISPLAY")))
  TRUE
}

#' Run code with a hidden window
#'
#' Many functions, such as those that load textures, fonts, shaders and
#' meshes, need an open window, because the window provides the OpenGL
#' context. `with_window()` opens a hidden window, evaluates `code`, and
#' closes the window again, also when `code` throws an error. If a window is
#' already open, `code` is evaluated in that window and the window stays
#' open.
#'
#' Code that draws must still be placed between [begin_drawing()] and
#' [end_drawing()]. To capture what is drawn, use [raylibr_screenshot()].
#'
#' @param code Code to evaluate while the window is open.
#' @param width An integer. Window width in pixels.
#' @param height An integer. Window height in pixels.
#'
#' @return The value of `code`.
#'
#' @examplesIf has_display()
#' with_window(get_screen_width())
#'
#' with_window({
#'   texture <- load_texture_from_image(gen_image_checked(64L, 64L, 8L, 8L, "red", "white"))
#'   size <- c(texture$width, texture$height)
#'   unload_texture(texture)
#'   size
#' })
#'
#' @eval .family_seealso("with_window")
#'
#' @export
with_window <- function(code, width = 640L, height = 480L) {
  if (!is_window_ready()) open_hidden_window(width, height)
  code
}

# Open a hidden window that is closed when the calling function exits.
# Returns the size at which knitr should display screenshots.
open_hidden_window <- function(width, height, envir = parent.frame()) {
  set_config_flags(flag$window_hidden + flag$window_highdpi)
  init_window(width, height, "raylibr")
  if (!is_window_ready()) {
    abort("Could not open a window. Is a display available and awake?", call = NULL)
  }
  do.call(on.exit, list(quote(close_window()), add = TRUE), envir = envir)
  c(width, height)
}

# Use the open window, e.g. inside with_window(), or open a hidden one
screenshot_window <- function(width, height, envir = parent.frame()) {
  if (is_window_ready()) return(c(get_screen_width(), get_screen_height()))
  open_hidden_window(width, height, envir)
}

#' Render a 2D scene to an image
#'
#' Creates a hidden window, calls the supplied drawing function
#' on a black background, and returns the captured framebuffer as an
#' \code{image} object. The image auto-displays in knitr documents
#' (like ggplot2 plots) and can be saved with \code{export_image()}.
#'
#' If a window is already open, for example inside [with_window()], that
#' window is used and left open, and `width` and `height` are ignored. This
#' way, textures, fonts and other resources that need a window can be
#' created before drawing them.
#'
#' @param draw A function containing drawing calls
#'   (e.g., \code{draw_circle}, \code{draw_text}).
#' @param width An integer. Window width in pixels.
#' @param height An integer. Window height in pixels.
#'
#' @return An object of class `image` holding the drawn frame. On HiDPI
#'   displays the framebuffer is captured at full pixel density (e.g.,
#'   1280x960 for a 640x480 window at 2x scale); knitr still displays it at
#'   \code{width} x \code{height}. Free it with [unload_image()] when it is
#'   no longer needed.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_circle(200L, 150L, 80.0, "yellow")
#' })
#'
#' with_window({
#'   texture <- load_texture_from_image(gen_image_checked(64L, 64L, 8L, 8L, "red", "white"))
#'   img <- raylibr_screenshot(function() draw_texture(texture, 100L, 100L, "white"))
#'   unload_texture(texture)
#'   img
#' })
#'
#' @eval .family_seealso("raylibr_screenshot")
#'
#' @export
raylibr_screenshot <- function(draw, width = 640L, height = 480L) {
  display_size <- screenshot_window(width, height)
  for (i in 1:2) {
    begin_drawing()
    clear_background("black")
    draw()
    end_drawing()
  }
  img <- load_image_from_screen()
  attr(img, "display_size") <- display_size
  img
}

#' Render a 3D scene to an image
#'
#' Creates a hidden window with a default camera, calls the supplied
#' drawing function inside a 3D mode block, and returns the captured
#' framebuffer as an \code{image} object. The camera is at (4, 4, 4) and
#' looks at the origin, where a 10 x 10 grid is drawn.
#'
#' If a window is already open, for example inside [with_window()], that
#' window is used and left open, and `width` and `height` are ignored.
#'
#' @param draw A function containing 3D drawing calls
#'   (e.g., \code{draw_cube}, \code{draw_sphere}).
#' @param width An integer. Window width in pixels.
#' @param height An integer. Window height in pixels.
#'
#' @return An object of class `image` holding the drawn frame. On HiDPI
#'   displays the framebuffer is captured at full pixel density (e.g.,
#'   1280x960 for a 640x480 window at 2x scale); knitr still displays it at
#'   \code{width} x \code{height}. Free it with [unload_image()] when it is
#'   no longer needed.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "red")
#' })
#'
#' @eval .family_seealso("raylibr_screenshot_3d")
#'
#' @export
raylibr_screenshot_3d <- function(draw, width = 640L, height = 480L) {
  display_size <- screenshot_window(width, height)
  cam <- camera_3d(c(4, 4, 4))
  for (i in 1:2) {
    begin_drawing()
    clear_background("black")
    begin_mode_3d(cam)
    draw_grid(10L, 1.0)
    draw()
    end_mode_3d()
    end_drawing()
  }
  img <- load_image_from_screen()
  attr(img, "display_size") <- display_size
  img
}

#' Image properties
#'
#' Get the width and height of an image in pixels, its number of mipmaps, or its
#' pixel format. They can't be set: use functions such as [image_resize()],
#' [image_mipmaps()] and [image_format()] instead.
#'
#' @param x An image.
#' @param name,i The name of the property: `"width"`, `"height"`, `"mipmaps"` or
#'   `"format"`.
#'
#' @return An integer. See [image_format()] for the meaning of the formats.
#'
#' @examples
#' img <- gen_image_color(200L, 100L, "steelblue")
#' img$width
#' image_rotate_cw(img)
#' img$width
#' unload_image(img)
#'
#' @name image_properties
NULL

#' @rdname image_properties
#' @export
`$.image` <- function(x, name) {
  if (typeof(x) != "externalptr") return(NextMethod())
  image_property(x, name)
}

#' @rdname image_properties
#' @export
`[[.image` <- function(x, i) {
  if (typeof(x) != "externalptr") return(NextMethod())
  image_property(x, i)
}

#' @export
`$<-.image` <- function(x, name, value) {
  if (typeof(x) != "externalptr") return(NextMethod())
  abort("The properties of an image can't be set. Use a function such as `image_resize()`.", call = NULL)
}

image_property <- function(x, name) {
  switch(as.character(name)[1],
    width = image_get_width_(x),
    height = image_get_height_(x),
    mipmaps = image_get_mipmaps_(x),
    format = image_get_format_(x),
    abort(paste0("`image` has no property ", name, "."), call = NULL)
  )
}

#' @importFrom grDevices as.raster
#' @export
print.image <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  grid::grid.newpage()
  grid::grid.raster(as.raster(image_to_raster_(x)),
                    width = grid::unit(1, "npc"),
                    height = grid::unit(1, "npc"),
                    interpolate = FALSE)
  invisible(x)
}

#' @exportS3Method knitr::knit_print
knit_print.image <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  f <- tempfile(tmpdir = ".", fileext = ".png")
  export_image(x, f)
  size <- attr(x, "display_size")
  # Empty caption plus an explicit alt attribute keeps pandoc from wrapping
  # the image in a <figure> with a caption.
  dims <- if (is.null(size)) "" else sprintf(" width=%d height=%d", size[1], size[2])
  knitr::asis_output(paste0('![](', f, '){.raylibr-image alt="Image rendered by raylibr"', dims, '}'))
}

# --- Camera mutation ----------------------------------------------------------

#' Update camera
#'
#' Update camera position for selected mode. Modifies the camera in place.
#'
#' @param camera A camera_3d.
#' @param mode An integer. Camera mode (use camera_mode enum).
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("update_camera")
#'
#' @examplesIf has_display()
#' cam <- camera_3d(c(0, 10, 10))
#' with_window({
#'   # The orbital mode rotates the camera around its target, by an angle that
#'   # depends on the time since the previous frame
#'   for (i in 1:3) {
#'     begin_drawing()
#'     end_drawing()
#'     update_camera(cam, camera_mode$orbital)
#'   }
#' })
#' cam$position
#'
#' @export
update_camera <- function(camera, mode) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_int(mode)) abort(paste0('`mode` must be an integer, not ', friendly_typeof(mode), '.'), call = NULL)
  update_camera_(camera, mode)
  invisible(camera)
}

#' Update camera pro
#'
#' Update camera movement/rotation. Modifies the camera in place.
#'
#' @param camera A camera_3d.
#' @param movement A numeric vector of length 3.
#' @param rotation A numeric vector of length 3.
#' @param zoom A number.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("update_camera_pro")
#'
#' @examples
#' cam <- camera_3d(c(0, 2, 10), target = c(0, 2, 0))
#' # Move 1 unit forward and turn 10 degrees to the right
#' update_camera_pro(cam, movement = c(1, 0, 0), rotation = c(10, 0, 0), zoom = 0)
#' cam$position
#' cam$target
#'
#' @export
update_camera_pro <- function(camera, movement, rotation, zoom) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_vector_3(movement)) abort(paste0('`movement` must be a numeric vector of length 3, not ', friendly_typeof(movement), '.'), call = NULL)
  if (!is_vector_3(rotation)) abort(paste0('`rotation` must be a numeric vector of length 3, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_float(zoom)) abort(paste0('`zoom` must be a number, not ', friendly_typeof(zoom), '.'), call = NULL)
  update_camera_pro_(camera, movement, rotation, zoom)
  invisible(camera)
}

# --- Vector2/3 array drawing --------------------------------------------------

#' Draw line strip
#'
#' Draw lines sequence (using gl lines).
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_line_strip")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 200, 350, 50, 150, 250), ncol = 2)
#' raylibr_screenshot(function() draw_line_strip(pts, "red"))
#'
#' @export
draw_line_strip <- function(points, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_line_strip_(points, as_color(color))
}

#' Draw triangle fan
#'
#' Draw a triangle fan defined by points (first vertex is the center).
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_triangle_fan")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(200, 300, 100, 300, 100, 50, 250, 250), ncol = 2)
#' raylibr_screenshot(function() draw_triangle_fan(pts, "blue"))
#'
#' @export
draw_triangle_fan <- function(points, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_triangle_fan_(points, as_color(color))
}

#' Draw triangle strip
#'
#' Draw a triangle strip defined by points.
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_triangle_strip")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 150, 250, 350, 80, 220, 80, 220), ncol = 2)
#' raylibr_screenshot(function() draw_triangle_strip(pts, "green"))
#'
#' @export
draw_triangle_strip <- function(points, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_triangle_strip_(points, as_color(color))
}

#' Draw spline linear
#'
#' Draw spline: linear, minimum 2 points.
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param thick A number. Line thickness.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_spline_linear")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 200, 350, 50, 250, 100), ncol = 2)
#' raylibr_screenshot(function() draw_spline_linear(pts, 3.0, "red"))
#'
#' @export
draw_spline_linear <- function(points, thick, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_spline_linear_(points, thick, as_color(color))
}

#' Draw spline basis
#'
#' Draw spline: B-Spline, minimum 4 points.
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param thick A number. Line thickness.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_spline_basis")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 150, 250, 350, 50, 200, 50, 250), ncol = 2)
#' raylibr_screenshot(function() draw_spline_basis(pts, 3.0, "blue"))
#'
#' @export
draw_spline_basis <- function(points, thick, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_spline_basis_(points, thick, as_color(color))
}

#' Draw spline catmull rom
#'
#' Draw spline: Catmull-Rom, minimum 4 points.
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param thick A number. Line thickness.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_spline_catmull_rom")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 150, 250, 350, 50, 250, 250, 50), ncol = 2)
#' raylibr_screenshot(function() draw_spline_catmull_rom(pts, 3.0, "green"))
#'
#' @export
draw_spline_catmull_rom <- function(points, thick, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_spline_catmull_rom_(points, thick, as_color(color))
}

#' Draw spline bezier quadratic
#'
#' Draw spline: Quadratic Bezier, minimum 3 points (1 control point).
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param thick A number. Line thickness.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_spline_bezier_quadratic")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 200, 350, 250, 50, 250), ncol = 2)
#' raylibr_screenshot(function() draw_spline_bezier_quadratic(pts, 3.0, "purple"))
#'
#' @export
draw_spline_bezier_quadratic <- function(points, thick, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_spline_bezier_quadratic_(points, thick, as_color(color))
}

#' Draw spline bezier cubic
#'
#' Draw spline: Cubic Bezier, minimum 4 points (2 control points).
#'
#' @param points A numeric matrix with 2 columns (x, y).
#' @param thick A number. Line thickness.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_spline_bezier_cubic")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(50, 150, 250, 350, 50, 250, 250, 50), ncol = 2)
#' raylibr_screenshot(function() draw_spline_bezier_cubic(pts, 3.0, "orange"))
#'
#' @export
draw_spline_bezier_cubic <- function(points, thick, color) {
  if (!is.matrix(points) || ncol(points) != 2) abort('`points` must be a numeric matrix with 2 columns.', call = NULL)
  draw_spline_bezier_cubic_(points, thick, as_color(color))
}

#' Draw triangle strip 3d
#'
#' Draw a triangle strip defined by points (3D version).
#'
#' @param points A numeric matrix with 3 columns (x, y, z).
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_triangle_strip_3d")
#'
#' @examplesIf has_display()
#' pts <- matrix(c(0, 1, 2, 3, 0, 1, 0, 1, 0, 0, 0, 0), ncol = 3)
#' raylibr_screenshot_3d(function() draw_triangle_strip_3d(pts, "red"))
#'
#' @export
draw_triangle_strip_3d <- function(points, color) {
  if (!is.matrix(points) || ncol(points) != 3) abort('`points` must be a numeric matrix with 3 columns.', call = NULL)
  draw_triangle_strip_3d_(points, as_color(color))
}

# --- Wave mutation ------------------------------------------------------------

#' Wave crop
#'
#' Crop a wave to defined frames range. Modifies the wave in place.
#'
#' @param wave A wave.
#' @param init_frame An integer. Initial frame.
#' @param final_frame An integer. Final frame.
#'
#' @return `wave`, invisibly. The wave is modified in place, so the result
#'   does not need to be assigned.
#'
#' @eval .family_seealso("wave_crop")
#'
#' @examples
#' wave <- load_wave(system.file("extdata", "beep.wav", package = "raylibr"))
#' # Keep the first 0.1 seconds (the beep has 22050 frames per second)
#' wave_crop(wave, 0L, 2205L)
#' path <- tempfile(fileext = ".wav")
#' export_wave(wave, path)
#' file.size(path)
#' unlink(path)
#' unload_wave(wave)
#'
#' @export
wave_crop <- function(wave, init_frame, final_frame) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  if (!is_int(init_frame)) abort(paste0('`init_frame` must be an integer, not ', friendly_typeof(init_frame), '.'), call = NULL)
  if (!is_int(final_frame)) abort(paste0('`final_frame` must be an integer, not ', friendly_typeof(final_frame), '.'), call = NULL)
  wave_crop_(wave, init_frame, final_frame)
  invisible(wave)
}

#' Wave format
#'
#' Convert wave data to desired format. Modifies the wave in place.
#'
#' @param wave A wave.
#' @param sample_rate An integer.
#' @param sample_size An integer.
#' @param channels An integer.
#'
#' @return `wave`, invisibly. The wave is modified in place, so the result
#'   does not need to be assigned.
#'
#' @eval .family_seealso("wave_format")
#'
#' @examples
#' wave <- load_wave(system.file("extdata", "beep.wav", package = "raylibr"))
#' # Convert from 22050 Hz, 16-bit to 11025 Hz, 8-bit, which halves the size twice
#' wave_format(wave, 11025L, 8L, 1L)
#' path <- tempfile(fileext = ".wav")
#' export_wave(wave, path)
#' file.size(path)
#' unlink(path)
#' unload_wave(wave)
#'
#' @export
wave_format <- function(wave, sample_rate, sample_size, channels) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  if (!is_int(sample_rate)) abort(paste0('`sample_rate` must be an integer, not ', friendly_typeof(sample_rate), '.'), call = NULL)
  if (!is_int(sample_size)) abort(paste0('`sample_size` must be an integer, not ', friendly_typeof(sample_size), '.'), call = NULL)
  if (!is_int(channels)) abort(paste0('`channels` must be an integer, not ', friendly_typeof(channels), '.'), call = NULL)
  wave_format_(wave, sample_rate, sample_size, channels)
  invisible(wave)
}

# --- Material/Model/Mesh mutation ---------------------------------------------

#' Set model texture
#'
#' Set texture for a material map of a model. Modifies the model in place.
#'
#' @param model A model.
#' @param material_id An integer. Material index.
#' @param map_type An integer. Material map type.
#' @param texture A texture.
#'
#' @return `model`, invisibly. The model is modified in place, so the result
#'   does not need to be assigned.
#'
#' @eval .family_seealso("set_model_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   model <- load_model_from_mesh(gen_mesh_cube(2, 2, 2))
#'   texture <- load_texture_from_image(gen_image_checked(64L, 64L, 16L, 16L, "orange", "white"))
#'   set_model_texture(model, 0L, material_map_index$albedo, texture)
#'   img <- raylibr_screenshot_3d(function() draw_model(model, c(0, 1, 0), 1, "white"))
#'   unload_model(model)
#'   unload_texture(texture)
#'   img
#' })
#'
#' @export
set_model_texture <- function(model, material_id, map_type, texture) {
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  if (!is_int(material_id)) abort(paste0('`material_id` must be an integer, not ', friendly_typeof(material_id), '.'), call = NULL)
  if (!is_int(map_type)) abort(paste0('`map_type` must be an integer, not ', friendly_typeof(map_type), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  set_model_texture_(model, material_id, map_type, texture)
  invisible(model)
}

#' Set material texture
#'
#' Set texture for a material map type. Modifies the material in place.
#'
#' @param material A material.
#' @param map_type An integer. Material map type.
#' @param texture A texture.
#'
#' @return `material`, invisibly. The material is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("set_material_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(1.5, 16L, 16L)
#'   material <- load_material_default()
#'   texture <- load_texture_from_image(gen_image_checked(64L, 64L, 8L, 8L, "purple", "white"))
#'   set_material_texture(material, material_map_index$albedo, texture)
#'   img <- raylibr_screenshot_3d(function() draw_mesh(mesh, material, matrix_translate(0, 1.5, 0)))
#'   unload_mesh(mesh)
#'   unload_texture(texture)
#'   img
#' })
#'
#' @export
set_material_texture <- function(material, map_type, texture) {
  if (!is_material(material)) abort(paste0('`material` must be a material, not ', friendly_typeof(material), '.'), call = NULL)
  if (!is_int(map_type)) abort(paste0('`map_type` must be an integer, not ', friendly_typeof(map_type), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  set_material_texture_(material, map_type, texture)
  invisible(material)
}

#' Set model mesh material
#'
#' Set material for a mesh in a model. Modifies the model in place.
#'
#' @param model A model.
#' @param mesh_id An integer. Mesh index.
#' @param material_id An integer. Material index.
#'
#' @return `model`, invisibly. The model is modified in place, so the result
#'   does not need to be assigned.
#'
#' @eval .family_seealso("set_model_mesh_material")
#'
#' @examplesIf has_display()
#' with_window({
#'   # A model made from one mesh has one mesh and one material, both with index 0
#'   model <- load_model_from_mesh(gen_mesh_cube(2, 2, 2))
#'   set_model_mesh_material(model, 0L, 0L)
#'   img <- raylibr_screenshot_3d(function() draw_model(model, c(0, 1, 0), 1, "skyblue"))
#'   unload_model(model)
#'   img
#' })
#'
#' @export
set_model_mesh_material <- function(model, mesh_id, material_id) {
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  if (!is_int(mesh_id)) abort(paste0('`mesh_id` must be an integer, not ', friendly_typeof(mesh_id), '.'), call = NULL)
  if (!is_int(material_id)) abort(paste0('`material_id` must be an integer, not ', friendly_typeof(material_id), '.'), call = NULL)
  set_model_mesh_material_(model, mesh_id, material_id)
  invisible(model)
}

#' Generate mesh tangents
#'
#' Compute mesh tangents. Modifies the mesh in place.
#'
#' @param mesh A mesh.
#'
#' @return `mesh`, invisibly. The mesh is modified in place, so the result
#'   does not need to be assigned.
#'
#' @eval .family_seealso("gen_mesh_tangents")
#'
#' @examplesIf has_display()
#' with_window({
#'   # Tangents are needed by shaders that use normal maps
#'   mesh <- gen_mesh_sphere(1, 16L, 16L)
#'   gen_mesh_tangents(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_tangents <- function(mesh) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  gen_mesh_tangents_(mesh)
  invisible(mesh)
}

#' Upload mesh
#'
#' Upload mesh vertex data to GPU (VRAM). Modifies the mesh in place.
#'
#' @param mesh A mesh.
#' @param dynamic A logical. Whether the mesh data is dynamic.
#'
#' @return `mesh`, invisibly. The mesh is modified in place: it gets the ids
#'   of its vertex array and buffers on the GPU.
#'
#' @details
#' The `gen_mesh_*()` functions upload their meshes already; uploading a
#' mesh a second time does nothing except log a warning.
#'
#' @eval .family_seealso("upload_mesh")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1, 1, 1)
#'   # Already uploaded by gen_mesh_cube(), so raylib only logs a warning
#'   upload_mesh(mesh, FALSE)
#'   unload_mesh(mesh)
#' })
#'
#' @export
upload_mesh <- function(mesh, dynamic) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  if (!is_bool(dynamic)) abort(paste0('`dynamic` must be a logical, not ', friendly_typeof(dynamic), '.'), call = NULL)
  upload_mesh_(mesh, dynamic)
  invisible(mesh)
}

# --- Changing images in place -------------------------------------------------

#' Image Draw Line Strip
#'
#' Draw connected lines within an image. Changes the image in place.
#'
#' @param dst An image.
#' @param points A numeric matrix with 2 columns (x, y): one row per point.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result
#'   doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @eval .family_seealso("image_draw_line_strip")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_line_strip(img, rbind(c(10, 190), c(70, 40), c(130, 150), c(190, 10)), "red")
#' img
#' unload_image(img)
#'
#' @export
image_draw_line_strip <- function(dst, points, color) {
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is.matrix(points) || !is.numeric(points) || ncol(points) != 2) {
    abort("`points` must be a numeric matrix with 2 columns (x, y).", call = NULL)
  }
  image_draw_line_strip_(dst, points, as_color(color))
  invisible(dst)
}

#' Image Draw Triangle Fan
#'
#' Draw a triangle fan within an image. The first point is shared by all triangles. Changes the image in place.
#'
#' @param dst An image.
#' @param points A numeric matrix with 2 columns (x, y): one row per point.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result
#'   doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @eval .family_seealso("image_draw_triangle_fan")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_triangle_fan(img, rbind(c(100, 180), c(180, 100), c(100, 20), c(20, 100)), "blue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_triangle_fan <- function(dst, points, color) {
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is.matrix(points) || !is.numeric(points) || ncol(points) != 2) {
    abort("`points` must be a numeric matrix with 2 columns (x, y).", call = NULL)
  }
  image_draw_triangle_fan_(dst, points, as_color(color))
  invisible(dst)
}

#' Image Draw Triangle Strip
#'
#' Draw a triangle strip within an image. Each point after the second adds a
#' triangle. Changes the image in place.
#'
#' @param dst An image.
#' @param points A numeric matrix with 2 columns (x, y): one row per point.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result
#'   doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @eval .family_seealso("image_draw_triangle_strip")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_triangle_strip(img, rbind(c(20, 20), c(20, 180), c(100, 20), c(180, 180)), "blue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_triangle_strip <- function(dst, points, color) {
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is.matrix(points) || !is.numeric(points) || ncol(points) != 2) {
    abort("`points` must be a numeric matrix with 2 columns (x, y).", call = NULL)
  }
  image_draw_triangle_strip_(dst, points, as_color(color))
  invisible(dst)
}

#' Image Kernel Convolution
#'
#' Apply a square convolution kernel to an image, for example to sharpen it or to
#' find edges. Changes the image in place.
#'
#' @param image An image.
#' @param kernel A square numeric matrix. Raylib also applies it to the alpha
#'   channel, so use a kernel whose values add up to 1 to keep an image opaque.
#'
#' @return `image`, invisibly. The image is changed in place, so the result
#'   doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @eval .family_seealso("image_kernel_convolution")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "white")
#' sharpen <- rbind(c(0, -1, 0), c(-1, 5, -1), c(0, -1, 0))
#' image_kernel_convolution(img, sharpen)
#' img
#' unload_image(img)
#'
#' @export
image_kernel_convolution <- function(image, kernel) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is.matrix(kernel) || !is.numeric(kernel) || nrow(kernel) != ncol(kernel) || nrow(kernel) < 1) {
    abort("`kernel` must be a square numeric matrix.", call = NULL)
  }
  image_kernel_convolution_(image, kernel)
  invisible(image)
}

# --- Matrix array function ----------------------------------------------------

#' Draw mesh instanced
#'
#' Draw multiple mesh instances with material and different transforms.
#'
#' @param mesh A mesh.
#' @param material A material.
#' @param transforms A list of 4x4 numeric matrices.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("draw_mesh_instanced")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1, 1, 1)
#'   material <- load_material_default()
#'   # One transform per instance: a row of cubes along the x axis
#'   transforms <- lapply(-2:2, function(i) matrix_translate(i * 1.5, 0.5, 0))
#'   img <- raylibr_screenshot_3d(function() draw_mesh_instanced(mesh, material, transforms))
#'   unload_mesh(mesh)
#'   img
#' })
#'
#' @export
draw_mesh_instanced <- function(mesh, material, transforms) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  if (!is_material(material)) abort(paste0('`material` must be a material, not ', friendly_typeof(material), '.'), call = NULL)
  if (!is.list(transforms)) abort('`transforms` must be a list of 4x4 matrices.', call = NULL)
  draw_mesh_instanced_(mesh, material, transforms)
}

# --- raymath output-pointer wrappers -----------------------------------------

#' Orthonormalize two Vector3
#'
#' Makes vectors normalized and orthogonal to each other.
#'
#' @param v1 A numeric vector of length 3.
#' @param v2 A numeric vector of length 3.
#'
#' @return A list with elements `v1` and `v2`, numeric vectors of length 3
#'   (x, y, z): `v1` normalized, and `v2` made perpendicular to `v1` and
#'   normalized.
#'
#' @eval .family_seealso("vector3_ortho_normalize")
#'
#' @examples
#' result <- vector3_ortho_normalize(c(1, 0, 0), c(0, 1, 0))
#' result$v1
#' result$v2
#'
#' @export
vector3_ortho_normalize <- function(v1, v2) {
  if (!is_vector_3(v1)) abort(paste0('`v1` must be a numeric vector of length 3, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_3(v2)) abort(paste0('`v2` must be a numeric vector of length 3, not ', friendly_typeof(v2), '.'), call = NULL)
  vector3_ortho_normalize_(v1, v2)
}

#' Quaternion to axis and angle
#'
#' Get the rotation angle and axis for a given quaternion.
#'
#' @param q A numeric vector of length 4 (quaternion).
#'
#' @return A list with elements `axis`, the rotation axis as a numeric vector
#'   of length 3 (x, y, z), and `angle`, the rotation angle in radians (a
#'   single number).
#'
#' @eval .family_seealso("quaternion_to_axis_angle")
#'
#' @examples
#' result <- quaternion_to_axis_angle(c(0, 0, 0, 1))
#' result$axis
#' result$angle
#'
#' @export
quaternion_to_axis_angle <- function(q) {
  if (!is_vector_4(q)) abort(paste0('`q` must be a numeric vector of length 4, not ', friendly_typeof(q), '.'), call = NULL)
  quaternion_to_axis_angle_(q)
}

#' Decompose a matrix
#'
#' Decompose a transformation matrix into its translation, rotation, and scale components.
#'
#' @param mat A 4x4 numeric matrix.
#'
#' @return A list with elements `translation`, a numeric vector of length 3
#'   (x, y, z); `rotation`, a quaternion as a numeric vector of length 4 (x,
#'   y, z, w); and `scale`, a numeric vector of length 3 with the scale factor
#'   along each axis.
#'
#' @eval .family_seealso("matrix_decompose")
#'
#' @examples
#' result <- matrix_decompose(diag(4))
#' result$translation
#' result$rotation
#' result$scale
#'
#' @export
matrix_decompose <- function(mat) {
  if (!is_raylib_matrix(mat)) abort(paste0('`mat` must be a 4x4 numeric matrix, not ', friendly_typeof(mat), '.'), call = NULL)
  matrix_decompose_(mat)
}

# --- rcamera wrappers --------------------------------------------------------

#' Get camera forward vector
#'
#' @param camera A camera_3d.
#'
#' @return A numeric vector of length 3 (x, y, z): the normalized direction the camera looks in, from its position to its target.
#'
#' @eval .family_seealso("get_camera_forward")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' get_camera_forward(cam)
#'
#' @export
get_camera_forward <- function(camera) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_camera_forward_(camera)
}

#' Get camera up vector
#'
#' @param camera A camera_3d.
#'
#' @return A numeric vector of length 3 (x, y, z): the normalized up direction of the camera.
#'
#' @eval .family_seealso("get_camera_up")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' get_camera_up(cam)
#'
#' @export
get_camera_up <- function(camera) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_camera_up_(camera)
}

#' Get camera right vector
#'
#' @param camera A camera_3d.
#'
#' @return A numeric vector of length 3 (x, y, z): the normalized direction to the right of the camera.
#'
#' @eval .family_seealso("get_camera_right")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' get_camera_right(cam)
#'
#' @export
get_camera_right <- function(camera) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_camera_right_(camera)
}

#' Get camera view matrix
#'
#' @param camera A camera_3d.
#'
#' @return A 4 x 4 numeric matrix: the view matrix of the camera, which
#'   transforms world coordinates to camera coordinates.
#'
#' @eval .family_seealso("get_camera_view_matrix")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' get_camera_view_matrix(cam)
#'
#' @export
get_camera_view_matrix <- function(camera) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_camera_view_matrix_(camera)
}

#' Get camera projection matrix
#'
#' @param camera A camera_3d.
#' @param aspect A number. Screen aspect ratio (width/height).
#'
#' @return A 4 x 4 numeric matrix: the perspective or orthographic projection
#'   matrix of the camera for the given aspect ratio.
#'
#' @eval .family_seealso("get_camera_projection_matrix")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' get_camera_projection_matrix(cam, 800 / 450)
#'
#' @export
get_camera_projection_matrix <- function(camera, aspect) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(aspect)) abort(paste0('`aspect` must be a number, not ', friendly_typeof(aspect), '.'), call = NULL)
  get_camera_projection_matrix_(camera, aspect)
}

#' Move camera forward
#'
#' @param camera A camera_3d.
#' @param distance A number.
#' @param move_in_world_plane A logical.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_move_forward")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_move_forward(cam, 1.0, TRUE)
#'
#' @export
camera_move_forward <- function(camera, distance, move_in_world_plane) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(distance)) abort(paste0('`distance` must be a number, not ', friendly_typeof(distance), '.'), call = NULL)
  if (!is_bool(move_in_world_plane)) abort(paste0('`move_in_world_plane` must be a logical, not ', friendly_typeof(move_in_world_plane), '.'), call = NULL)
  camera_move_forward_(camera, distance, move_in_world_plane)
  invisible(camera)
}

#' Move camera up
#'
#' @param camera A camera_3d.
#' @param distance A number.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_move_up")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_move_up(cam, 1.0)
#'
#' @export
camera_move_up <- function(camera, distance) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(distance)) abort(paste0('`distance` must be a number, not ', friendly_typeof(distance), '.'), call = NULL)
  camera_move_up_(camera, distance)
  invisible(camera)
}

#' Move camera right
#'
#' @param camera A camera_3d.
#' @param distance A number.
#' @param move_in_world_plane A logical.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_move_right")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_move_right(cam, 1.0, TRUE)
#'
#' @export
camera_move_right <- function(camera, distance, move_in_world_plane) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(distance)) abort(paste0('`distance` must be a number, not ', friendly_typeof(distance), '.'), call = NULL)
  if (!is_bool(move_in_world_plane)) abort(paste0('`move_in_world_plane` must be a logical, not ', friendly_typeof(move_in_world_plane), '.'), call = NULL)
  camera_move_right_(camera, distance, move_in_world_plane)
  invisible(camera)
}

#' Move camera to target
#'
#' @param camera A camera_3d.
#' @param delta A number.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_move_to_target")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_move_to_target(cam, 1.0)
#'
#' @export
camera_move_to_target <- function(camera, delta) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(delta)) abort(paste0('`delta` must be a number, not ', friendly_typeof(delta), '.'), call = NULL)
  camera_move_to_target_(camera, delta)
  invisible(camera)
}

#' Rotate camera around up axis (yaw)
#'
#' @param camera A camera_3d.
#' @param angle A number. Rotation angle in radians.
#' @param rotate_around_target A logical.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_yaw")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_yaw(cam, 0.1, TRUE)
#'
#' @export
camera_yaw <- function(camera, angle, rotate_around_target) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(angle)) abort(paste0('`angle` must be a number, not ', friendly_typeof(angle), '.'), call = NULL)
  if (!is_bool(rotate_around_target)) abort(paste0('`rotate_around_target` must be a logical, not ', friendly_typeof(rotate_around_target), '.'), call = NULL)
  camera_yaw_(camera, angle, rotate_around_target)
  invisible(camera)
}

#' Rotate camera around right axis (pitch)
#'
#' @param camera A camera_3d.
#' @param angle A number. Rotation angle in radians.
#' @param lock_view A logical.
#' @param rotate_around_target A logical.
#' @param rotate_up A logical.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_pitch")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_pitch(cam, 0.1, TRUE, TRUE, FALSE)
#'
#' @export
camera_pitch <- function(camera, angle, lock_view, rotate_around_target, rotate_up) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(angle)) abort(paste0('`angle` must be a number, not ', friendly_typeof(angle), '.'), call = NULL)
  if (!is_bool(lock_view)) abort(paste0('`lock_view` must be a logical, not ', friendly_typeof(lock_view), '.'), call = NULL)
  if (!is_bool(rotate_around_target)) abort(paste0('`rotate_around_target` must be a logical, not ', friendly_typeof(rotate_around_target), '.'), call = NULL)
  if (!is_bool(rotate_up)) abort(paste0('`rotate_up` must be a logical, not ', friendly_typeof(rotate_up), '.'), call = NULL)
  camera_pitch_(camera, angle, lock_view, rotate_around_target, rotate_up)
  invisible(camera)
}

#' Rotate camera around forward axis (roll)
#'
#' @param camera A camera_3d.
#' @param angle A number. Rotation angle in radians.
#'
#' @return `camera`, invisibly. The camera is modified in place, so the
#'   result does not need to be assigned.
#'
#' @eval .family_seealso("camera_roll")
#'
#' @examples
#' cam <- camera_3d(c(0, 10, 10))
#' camera_roll(cam, 0.1)
#'
#' @export
camera_roll <- function(camera, angle) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_float(angle)) abort(paste0('`angle` must be a number, not ', friendly_typeof(angle), '.'), call = NULL)
  camera_roll_(camera, angle)
  invisible(camera)
}

# --- raygui manual wrappers ---------------------------------------------------

#' Gui Scroll Panel
#'
#' Scroll panel control, returns scroll offset and view rectangle.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param content A rectangle (content area).
#' @param scroll A numeric vector of length 2 (current scroll offset).
#' @param view A rectangle (current view area).
#'
#' @return A list with `result`, a single integer (always 0); `scroll`, the
#'   updated scroll offset as a numeric vector of length 2 (x, y), in pixels;
#'   and `view`, the visible part of the panel as a rectangle, to use with
#'   [begin_scissor_mode()] when drawing the content.
#'
#' @eval .family_seealso("gui_scroll_panel")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' state$scroll <- c(0, -50)
#' img <- raylibr_screenshot(function() {
#'   panel <- gui_scroll_panel(rectangle(20, 20, 300, 200), "Scroll panel",
#'                             rectangle(0, 0, 500, 400), state$scroll,
#'                             rectangle(0, 0, 0, 0))
#'   state$scroll <- panel$scroll
#'   view <- panel$view
#'   begin_scissor_mode(as.integer(view$x), as.integer(view$y),
#'                      as.integer(view$width), as.integer(view$height))
#'   # Content scrolls with the panel: offset its position by the scroll offset
#'   x <- as.integer(view$x + 150 + state$scroll[1])
#'   y <- as.integer(view$y + 150 + state$scroll[2])
#'   draw_circle(x, y, 80, "orange")
#'   end_scissor_mode()
#' })
#' state$scroll
#' img
#'
#' @export
gui_scroll_panel <- function(bounds, text, content, scroll, view) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_rectangle(content)) abort(paste0('`content` must be a rectangle, not ', friendly_typeof(content), '.'), call = NULL)
  if (!is_vector_2(scroll)) abort(paste0('`scroll` must be a numeric vector of length 2, not ', friendly_typeof(scroll), '.'), call = NULL)
  if (!is_rectangle(view)) abort(paste0('`view` must be a rectangle, not ', friendly_typeof(view), '.'), call = NULL)
  gui_scroll_panel_(bounds, text, content, scroll, view)
}

#' Gui Text Box
#'
#' Text box control, updates text string.
#'
#' @param bounds A rectangle.
#' @param text A string (current text).
#' @param text_size An integer (max text size).
#' @param edit_mode A logical.
#'
#' @return A list with `result`, a single integer that is 1 when the user
#'   clicked the box or pressed Enter (to toggle `edit_mode`) and 0
#'   otherwise, and `text`, the (edited) text as a single string.
#'
#' @eval .family_seealso("gui_text_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$box <- gui_text_box(rectangle(20, 20, 250, 40), "Hello, raygui!", 64L, FALSE)
#' })
#' state$box
#' img
#'
#' @export
gui_text_box <- function(bounds, text, text_size, edit_mode) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  gui_text_box_(bounds, text, text_size, edit_mode)
}

#' Gui Text Input Box
#'
#' Text input box control with title and buttons.
#'
#' @param bounds A rectangle.
#' @param title A string.
#' @param message A string.
#' @param text A string (current text).
#' @param text_size An integer (max text size).
#' @param btn_text A string (button labels separated by semicolons).
#' @param btn_active An integer (current active button).
#' @param secret_view_active A logical.
#'
#' @return A list with `result`, a single integer that is 1 if one of the
#'   buttons or the close button was clicked and 0 otherwise; `text`, the
#'   (edited) text as a single string; `btn_active`, a single integer: the
#'   number of the button that was clicked (1 for the first button), or 0
#'   for the close button; and `secret_view_active`, a single logical that is
#'   `TRUE` if a secret text is shown as plain text.
#'
#' @eval .family_seealso("gui_text_input_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$input <- gui_text_input_box(rectangle(100, 100, 400, 200), "Name",
#'                                     "What is your name?", "Ada", 64L,
#'                                     "Ok;Cancel", 0L, FALSE)
#' })
#' state$input$btn_active
#' img
#'
#' @export
gui_text_input_box <- function(bounds, title, message, text, text_size, btn_text,
                                btn_active, secret_view_active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  gui_text_input_box_(bounds, title, message, text, text_size, btn_text,
                       btn_active, secret_view_active)
}

#' Gui Value Box Float
#'
#' Value box control for float values.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param text_value A string (current text representation).
#' @param value A number (current float value).
#' @param edit_mode A logical.
#'
#' @return A list with `result`, a single integer that is 1 when the user
#'   clicked the box or pressed Enter (to toggle `edit_mode`) and 0
#'   otherwise; `text_value`, the text shown in the box as a single string;
#'   and `value`, the number parsed from it.
#'
#' @eval .family_seealso("gui_value_box_float")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$box <- gui_value_box_float(rectangle(120, 20, 120, 30), "Speed ", "2.5", 2.5, FALSE)
#' })
#' state$box$value
#' img
#'
#' @export
gui_value_box_float <- function(bounds, text, text_value, value, edit_mode) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  gui_value_box_float_(bounds, text, text_value, value, edit_mode)
}

#' Export R script as webR HTML
#'
#' Generate an HTML file that runs a raylibr R script in the browser
#' using webR. Input features (mouse, keyboard, audio) are auto-detected
#' from the R code.
#'
#' @param script Path to an R script file.
#' @param output Path for the output HTML file. Defaults to replacing
#'   the \code{.R} extension with \code{.html}.
#' @param title Page title. Auto-detected from \code{init_window()} if
#'   not specified.
#' @param width Canvas width in pixels. Auto-detected from
#'   \code{init_window()} if not specified.
#' @param height Canvas height in pixels. Auto-detected from
#'   \code{init_window()} if not specified.
#' @param background CSS background color for the page.
#' @param cursor CSS cursor style for the canvas (e.g., \code{"crosshair"},
#'   \code{"default"}). When \code{NULL} (the default), no cursor rule is
#'   emitted.
#'
#' @return A single string, invisibly: the path of the HTML file that was
#'   written. Also copies required
#'   JavaScript helper files (\code{coi-serviceworker.js},
#'   \code{raylibr-host.js}, \code{raylibr-audio.js}) to the output
#'   directory if they are not already present.
#'
#' @details
#' The generated HTML expects a \code{repo/} subdirectory containing
#' the raylibr webR package built with \code{inst/wasm/build-webr.sh}.
#'
#' Input features are detected by scanning the R code:
#' \itemize{
#'   \item Mouse position: \code{get_mouse_position()}, etc.
#'   \item Mouse buttons: \code{is_mouse_button_down()}, etc.
#'   \item Keyboard (one-shot): \code{get_key_pressed()},
#'     \code{is_key_pressed()}
#'   \item Keyboard (held): \code{is_key_down()}
#'   \item Text input: \code{gui_text_box()}, \code{get_char_pressed()}
#'   \item Audio: \code{init_audio_device()}, \code{load_sound()}, etc.
#' }
#'
#' Key mappings are built automatically from \code{key$...} references
#' in the script. The JavaScript keyboard handler includes a
#' single-character fallback so letter, digit, and punctuation keys
#' work without explicit map entries.
#'
#' @examples
#' script <- tempfile(fileext = ".R")
#' writeLines(c(
#'   'library(raylibr)',
#'   'init_window(400L, 300L, "Hello")',
#'   'while (!window_should_close()) {',
#'   '  begin_drawing()',
#'   '  clear_background("white")',
#'   '  draw_text("Hello, browser!", 100L, 140L, 20L, "black")',
#'   '  end_drawing()',
#'   '}',
#'   'close_window()'
#' ), script)
#' out_dir <- file.path(tempdir(), "game")
#' dir.create(out_dir)
#' export_html(script, file.path(out_dir, "index.html"))
#' list.files(out_dir)
#' unlink(c(script, out_dir), recursive = TRUE)
#'
#' @eval .family_seealso("export_html")
#'
#' @export
export_html <- function(script, output = NULL, title = NULL,
                        width = NULL, height = NULL,
                        background = "#000", cursor = NULL) {

  code <- paste(readLines(script, warn = FALSE), collapse = "\n")

  # --- Resolve init_window() arguments ----------------------------------
  env <- list()
  for (m in regmatches(code, gregexpr("(\\w+)\\s*<-\\s*(\\d+)(?=[^.])", code, perl = TRUE))[[1]]) {
    p <- regmatches(m, regexec("(\\w+)\\s*<-\\s*(\\d+)", m))[[1]]
    if (length(p) == 3) env[[p[2]]] <- as.integer(p[3])
  }
  for (m in regmatches(code, gregexpr("(\\w+)\\s*<-\\s*c\\((\\d+(?:\\s*,\\s*\\d+)*)\\)", code, perl = TRUE))[[1]]) {
    p <- regmatches(m, regexec("(\\w+)\\s*<-\\s*c\\(([^)]+)\\)", m))[[1]]
    if (length(p) == 3) env[[p[2]]] <- as.integer(strsplit(p[3], "\\s*,\\s*")[[1]])
  }

  resolve_int <- function(expr) {
    expr <- trimws(expr)
    if (grepl("^\\d+L?$", expr)) return(as.integer(sub("L$", "", expr)))
    if (!is.null(env[[expr]])) return(env[[expr]][1])
    idx <- regmatches(expr, regexec("^(\\w+)\\[\\s*(\\d+)\\s*\\]$", expr))[[1]]
    if (length(idx) == 3 && !is.null(env[[idx[2]]])) {
      i <- as.integer(idx[3])
      v <- env[[idx[2]]]
      if (i <= length(v)) return(v[i])
    }
    NULL
  }

  iw <- regmatches(code, regexec(
    "init_window\\s*\\(\\s*([^,]+?)\\s*,\\s*([^,]+?)\\s*,\\s*([^)]+?)\\s*\\)",
    code))[[1]]
  if (length(iw) >= 4) {
    if (is.null(width))  width  <- resolve_int(iw[2])
    if (is.null(height)) height <- resolve_int(iw[3])
    if (is.null(title)) {
      tm <- regmatches(iw[4], regexec('"([^"]*)"', iw[4]))[[1]]
      if (length(tm) >= 2) title <- tm[2]
    }
  }
  if (is.null(width))  width  <- 600L
  if (is.null(height)) height <- 400L
  if (is.null(title))  title  <- tools::file_path_sans_ext(basename(script))

  # --- Feature detection ------------------------------------------------
  has_gui <- grepl("gui_button|gui_toggle|gui_check_box|gui_slider|gui_combo_box|gui_spinner|gui_scroll_panel|gui_text_box|gui_text_input_box|gui_color_bar|gui_value_box", code)
  has_mouse <- has_gui || grepl(
    "get_mouse_position|get_mouse_delta|is_cursor_on_screen|set_mouse_cursor|get_mouse_x|get_mouse_y|get_mouse_wheel_move",
    code)
  has_mouse_buttons <- has_gui || grepl(
    "is_mouse_button_down|is_mouse_button_pressed|is_mouse_button_released",
    code)
  has_key_pressed <- grepl("get_key_pressed|is_key_pressed", code)
  has_key_down <- grepl("is_key_down", code)
  has_char_input <- grepl("gui_text_box|gui_text_input_box|get_char_pressed", code)
  has_audio <- grepl("init_audio_device|load_sound|load_music_stream", code)

  # --- Key extraction ---------------------------------------------------
  all_key_names <- unique(sub("^key\\$", "",
    regmatches(code, gregexpr("key\\$[a-z_0-9]+", code))[[1]]))

  kd_pat <- regmatches(code, gregexpr(
    "is_key_down\\s*\\(\\s*key\\$([a-z_0-9]+)\\s*\\)", code))[[1]]
  keydown_keys <- unique(sub(".*key\\$([a-z_0-9]+).*", "\\1", kd_pat))

  # Keys with multi-character e.key names (need explicit keyMap entries)
  key_js_name <- c(
    up = "ArrowUp", down = "ArrowDown", left = "ArrowLeft", right = "ArrowRight",
    enter = "Enter", escape = "Escape", tab = "Tab", backspace = "Backspace",
    delete = "Delete", insert = "Insert", home = "Home", end = "End",
    page_up = "PageUp", page_down = "PageDown",
    f1 = "F1", f2 = "F2", f3 = "F3", f4 = "F4", f5 = "F5", f6 = "F6",
    f7 = "F7", f8 = "F8", f9 = "F9", f10 = "F10", f11 = "F11", f12 = "F12")

  keymap_entries <- character(0)
  if (has_key_pressed) {
    for (kn in all_key_names) {
      js_name <- key_js_name[kn]
      if (is.na(js_name)) next
      raylib_code <- key[[kn]]
      if (is.null(raylib_code)) next
      keymap_entries <- c(keymap_entries, paste0(js_name, ": ", raylib_code))
    }
  }

  # Fixed keydown bitmask (must match patch_raylib.py)
  kd_bit  <- c(w = 1L, a = 2L, s = 4L, d = 8L,
               left = 16L, right = 32L, up = 64L, down = 128L,
               space = 256L, left_bracket = 512L, right_bracket = 1024L,
               period = 2048L, comma = 4096L,
               left_shift = 8192L, right_shift = 16384L)
  kd_code <- c(w = "KeyW", a = "KeyA", s = "KeyS", d = "KeyD",
               left = "ArrowLeft", right = "ArrowRight",
               up = "ArrowUp", down = "ArrowDown",
               space = "Space", left_bracket = "BracketLeft",
               right_bracket = "BracketRight",
               period = "Period", comma = "Comma",
               left_shift = "ShiftLeft", right_shift = "ShiftRight")

  keydown_entries <- character(0)
  if (has_key_down) {
    for (kn in keydown_keys) {
      if (!is.na(kd_bit[kn]) && !is.na(kd_code[kn]))
        keydown_entries <- c(keydown_entries,
                             paste0(kd_code[kn], ": ", kd_bit[kn]))
    }
  }
  if (has_char_input) {
    for (kn in c("left_shift", "right_shift")) {
      entry <- paste0(kd_code[kn], ": ", kd_bit[kn])
      if (!(entry %in% keydown_entries))
        keydown_entries <- c(keydown_entries, entry)
    }
  }

  # --- Build initRaylibr config -----------------------------------------
  input_parts <- character(0)
  if (has_mouse) input_parts <- c(input_parts, "    mouse: true")
  if (has_mouse_buttons) input_parts <- c(input_parts, "    mouseButtons: true")
  if (has_key_pressed) {
    if (length(keymap_entries) > 0) {
      input_parts <- c(input_parts, paste0(
        "    keyMap: { ", paste(keymap_entries, collapse = ", "), " }"))
    } else {
      input_parts <- c(input_parts, "    keyMap: {}")
    }
  }
  if (length(keydown_entries) > 0) {
    input_parts <- c(input_parts, paste0(
      "    keydownMap: { ", paste(keydown_entries, collapse = ", "), " }"))
  }
  if (has_char_input) input_parts <- c(input_parts, "    charInput: true")

  has_input <- length(input_parts) > 0
  has_keyboard <- has_key_pressed || length(keydown_entries) > 0

  opts <- c("  canvas: document.getElementById('canvas')",
            "  loadingEl: document.getElementById('loading')")
  if (has_input) {
    opts <- c(opts, paste0("  input: {\n",
                           paste(input_parts, collapse = ",\n"), ",\n  }"))
  }
  if (has_audio) opts <- c(opts, "  audio: true")
  if (has_keyboard && !has_char_input) opts <- c(opts, "  focusOnFirstFrame: true")
  if (has_mouse_buttons || has_char_input) opts <- c(opts, "  focusOnMousedown: true")

  opts_js <- paste(opts, collapse = ",\n")

  # --- Escape R code for JS template literal ----------------------------
  js_code <- gsub("\\", "\\\\", code, fixed = TRUE)
  js_code <- gsub("`", "\\`", js_code, fixed = TRUE)
  js_code <- gsub("${", "\\${", js_code, fixed = TRUE)

  # --- Assemble HTML ----------------------------------------------------
  html <- paste0(
    "<!DOCTYPE html>\n",
    "<html lang=\"en\">\n",
    "<head>\n",
    "<script src=\"coi-serviceworker.js\"></script>\n",
    "<meta charset=\"utf-8\">\n",
    "<meta name=\"viewport\" content=\"width=device-width\">\n",
    "<title>", title, "</title>\n",
    "<style>\n",
    "  * { margin: 0; padding: 0; box-sizing: border-box; }\n",
    "  body { background: ", background,
    "; display: flex; justify-content: center; align-items: center; min-height: 100vh; }\n",
    "  canvas { display: block; image-rendering: pixelated;",
    if (!is.null(cursor)) paste0(" cursor: ", cursor, ";") else "", " }\n",
    "  #loading { position: absolute; color: #888; font-family: monospace; font-size: 14px; }\n",
    "</style>\n",
    "</head>\n",
    "<body>\n",
    "<canvas id=\"canvas\" width=\"", width, "\" height=\"", height,
    "\" tabindex=\"0\"></canvas>\n",
    "<div id=\"loading\">Loading raylibr...</div>\n",
    "\n",
    "<script type=\"module\">\n",
    "import { initRaylibr } from './raylibr-host.js';\n",
    "\n",
    "const { webR } = await initRaylibr({\n",
    opts_js, ",\n",
    "}).catch(e => { document.getElementById('loading').textContent = 'Error: ' + e.message; throw e; });\n",
    "\n",
    "await webR.evalR(`\n",
    js_code, "\n`);\n",
    "</script>\n",
    "</body>\n",
    "</html>\n")

  # --- Write output -----------------------------------------------------
  if (is.null(output)) output <- sub("\\.[Rr]$", ".html", script)
  cat(html, file = output)

  outdir <- dirname(normalizePath(output, mustWork = FALSE))
  webr_dir <- system.file("webr", package = "raylibr")
  if (nzchar(webr_dir)) {
    for (f in c("coi-serviceworker.js", "raylibr-host.js", "raylibr-audio.js")) {
      dst <- file.path(outdir, f)
      if (!file.exists(dst)) file.copy(file.path(webr_dir, f), dst)
    }
  }

  message("Wrote ", output)
  message("Serve with a local web server. A 'repo/' subdirectory with the ",
          "raylibr webR package is required.")
  invisible(output)
}

#' Get Spline Point Bezier Quad (deprecated)
#'
#' Raylib 6.2 renamed this function. Use
#' [get_spline_point_bezier_quadratic()] instead, which takes the same
#' arguments.
#'
#' @param p1 A numeric vector of length 2: the start point.
#' @param c2 A numeric vector of length 2: the control point.
#' @param p3 A numeric vector of length 2: the end point.
#' @param t A number from 0 to 1: the position on the curve.
#'
#' @return A numeric vector of length 2 (x, y): the point on the quadratic
#'   Bezier curve at parameter `t`.
#'
#' @eval .family_seealso("get_spline_point_bezier_quad")
#'
#' @examples
#' # Instead of get_spline_point_bezier_quad():
#' get_spline_point_bezier_quadratic(c(0, 0), c(50, 100), c(100, 0), 0.5)
#'
#' @export
get_spline_point_bezier_quad <- function(p1, c2, p3, t) {
  .Deprecated("get_spline_point_bezier_quadratic")
  get_spline_point_bezier_quadratic(p1, c2, p3, t)
}

abort <- function(message, call = NULL) {
  if (requireNamespace("rlang", quietly = TRUE)) {
    rlang::abort(message, call = call)
  } else {
    base::stop(message, call. = !is.null(call))
  }
}
