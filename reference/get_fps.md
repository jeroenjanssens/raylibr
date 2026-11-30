# Get Fps

Get current FPS.

## Usage

``` r
get_fps()
```

## Value

A single integer: the number of frames rendered in the last second
(frames per second).

## Note

This function has been auto-generated from the following Raylib function
definition:

    int GetFPS(void);

## See also

Other Drawing & timing:
[`begin_drawing()`](https://raylibr.jeroenjanssens.com/reference/begin_drawing.md),
[`clear_background()`](https://raylibr.jeroenjanssens.com/reference/clear_background.md),
[`draw_fps()`](https://raylibr.jeroenjanssens.com/reference/draw_fps.md),
[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md),
[`get_frame_time()`](https://raylibr.jeroenjanssens.com/reference/get_frame_time.md),
[`get_time()`](https://raylibr.jeroenjanssens.com/reference/get_time.md),
[`poll_input_events()`](https://raylibr.jeroenjanssens.com/reference/poll_input_events.md),
[`set_target_fps()`](https://raylibr.jeroenjanssens.com/reference/set_target_fps.md),
[`swap_screen_buffer()`](https://raylibr.jeroenjanssens.com/reference/swap_screen_buffer.md)

## Examples

``` r
with_window({
  set_target_fps(30L)
  # The frame rate is averaged over the last frames
  for (i in 1:30) {
    begin_drawing()
    end_drawing()
  }
  get_fps()
})
#> [1] 884
```
