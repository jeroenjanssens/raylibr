# Poll Input Events

Register all input events.

## Usage

``` r
poll_input_events()
```

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void PollInputEvents(void);

## See also

Other Drawing & timing:
[`begin_drawing()`](https://raylibr.jeroenjanssens.com/reference/begin_drawing.md),
[`clear_background()`](https://raylibr.jeroenjanssens.com/reference/clear_background.md),
[`draw_fps()`](https://raylibr.jeroenjanssens.com/reference/draw_fps.md),
[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md),
[`get_fps()`](https://raylibr.jeroenjanssens.com/reference/get_fps.md),
[`get_frame_time()`](https://raylibr.jeroenjanssens.com/reference/get_frame_time.md),
[`get_time()`](https://raylibr.jeroenjanssens.com/reference/get_time.md),
[`set_target_fps()`](https://raylibr.jeroenjanssens.com/reference/set_target_fps.md),
[`swap_screen_buffer()`](https://raylibr.jeroenjanssens.com/reference/swap_screen_buffer.md)

## Examples

``` r
with_window({
  poll_input_events()
})
```
