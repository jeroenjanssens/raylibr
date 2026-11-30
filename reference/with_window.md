# Run code with a hidden window

Many functions, such as those that load textures, fonts, shaders and
meshes, need an open window, because the window provides the OpenGL
context. `with_window()` opens a hidden window, evaluates `code`, and
closes the window again, also when `code` throws an error. If a window
is already open, `code` is evaluated in that window and the window stays
open.

## Usage

``` r
with_window(code, width = 640L, height = 480L)
```

## Arguments

- code:

  Code to evaluate while the window is open.

- width:

  An integer. Window width in pixels.

- height:

  An integer. Window height in pixels.

## Value

The value of `code`.

## Details

Code that draws must still be placed between
[`begin_drawing()`](https://raylibr.jeroenjanssens.com/reference/begin_drawing.md)
and
[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md).
To capture what is drawn, use
[`raylibr_screenshot()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot.md).

## See also

Other Utility:
[`get_clipboard_image()`](https://raylibr.jeroenjanssens.com/reference/get_clipboard_image.md),
[`get_clipboard_text()`](https://raylibr.jeroenjanssens.com/reference/get_clipboard_text.md),
[`get_random_value()`](https://raylibr.jeroenjanssens.com/reference/get_random_value.md),
[`has_display()`](https://raylibr.jeroenjanssens.com/reference/has_display.md),
[`open_url()`](https://raylibr.jeroenjanssens.com/reference/open_url.md),
[`raylib_version()`](https://raylibr.jeroenjanssens.com/reference/raylib_version.md),
[`raylibr_resource()`](https://raylibr.jeroenjanssens.com/reference/raylibr_resource.md),
[`raylibr_screenshot()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot.md),
[`raylibr_screenshot_3d()`](https://raylibr.jeroenjanssens.com/reference/raylibr_screenshot_3d.md),
[`set_clipboard_text()`](https://raylibr.jeroenjanssens.com/reference/set_clipboard_text.md),
[`set_config_flags()`](https://raylibr.jeroenjanssens.com/reference/set_config_flags.md),
[`set_exit_key()`](https://raylibr.jeroenjanssens.com/reference/set_exit_key.md),
[`set_random_seed()`](https://raylibr.jeroenjanssens.com/reference/set_random_seed.md),
[`set_trace_log_level()`](https://raylibr.jeroenjanssens.com/reference/set_trace_log_level.md),
[`take_screenshot()`](https://raylibr.jeroenjanssens.com/reference/take_screenshot.md),
[`wait_time()`](https://raylibr.jeroenjanssens.com/reference/wait_time.md)

## Examples

``` r
with_window(get_screen_width())
#> [1] 640

with_window({
  texture <- load_texture_from_image(gen_image_checked(64L, 64L, 8L, 8L, "red", "white"))
  size <- c(texture$width, texture$height)
  unload_texture(texture)
  size
})
#> [1] 64 64
```
