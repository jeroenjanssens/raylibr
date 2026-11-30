# Swap Screen Buffer

Swap back buffer with front buffer (screen drawing).

## Usage

``` r
swap_screen_buffer()
```

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void SwapScreenBuffer(void);

## See also

Other Drawing & timing:
[`begin_drawing()`](https://raylibr.jeroenjanssens.com/reference/begin_drawing.md),
[`clear_background()`](https://raylibr.jeroenjanssens.com/reference/clear_background.md),
[`draw_fps()`](https://raylibr.jeroenjanssens.com/reference/draw_fps.md),
[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md),
[`get_fps()`](https://raylibr.jeroenjanssens.com/reference/get_fps.md),
[`get_frame_time()`](https://raylibr.jeroenjanssens.com/reference/get_frame_time.md),
[`get_time()`](https://raylibr.jeroenjanssens.com/reference/get_time.md),
[`poll_input_events()`](https://raylibr.jeroenjanssens.com/reference/poll_input_events.md),
[`set_target_fps()`](https://raylibr.jeroenjanssens.com/reference/set_target_fps.md)

## Examples

``` r
with_window({
  swap_screen_buffer()
})
```
