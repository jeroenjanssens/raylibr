# Get Clipboard Image

Get clipboard image content.

## Usage

``` r
get_clipboard_image()
```

## Value

An object of class `image`: the current clipboard image content, or an
image with no data if the clipboard does not contain an image. Free it
with
[`unload_image()`](https://raylibr.jeroenjanssens.com/reference/unload_image.md)
when no longer needed.

## Note

This function has been auto-generated from the following Raylib function
definition:

    Image GetClipboardImage(void);

## See also

Other Utility:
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
[`wait_time()`](https://raylibr.jeroenjanssens.com/reference/wait_time.md),
[`with_window()`](https://raylibr.jeroenjanssens.com/reference/with_window.md)

## Examples

``` r
if (FALSE) { # interactive() && has_display()
# Reading the clipboard requires an active user session; guarded accordingly.
with_window({
  img <- get_clipboard_image()
  if (is_image_valid(img)) {
    unload_image(img)
    TRUE
  } else {
    FALSE
  }
})
}
```
