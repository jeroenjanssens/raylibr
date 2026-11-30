# Clear Background

Set background color (framebuffer clear color).

## Usage

``` r
clear_background(color = "white")
```

## Arguments

- color:

  A color.

## Value

No return value, called for the side effect of drawing.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void ClearBackground(Color color);

## See also

Other Drawing & timing:
[`begin_drawing()`](https://raylibr.jeroenjanssens.com/reference/begin_drawing.md),
[`draw_fps()`](https://raylibr.jeroenjanssens.com/reference/draw_fps.md),
[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md),
[`get_fps()`](https://raylibr.jeroenjanssens.com/reference/get_fps.md),
[`get_frame_time()`](https://raylibr.jeroenjanssens.com/reference/get_frame_time.md),
[`get_time()`](https://raylibr.jeroenjanssens.com/reference/get_time.md),
[`poll_input_events()`](https://raylibr.jeroenjanssens.com/reference/poll_input_events.md),
[`set_target_fps()`](https://raylibr.jeroenjanssens.com/reference/set_target_fps.md),
[`swap_screen_buffer()`](https://raylibr.jeroenjanssens.com/reference/swap_screen_buffer.md)

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("skyblue")
  draw_text("clear_background()", 60L, 100L, 20L, "white")
})
```
