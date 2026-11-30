# Set Gestures Enabled

Enable a set of gestures using flags.

## Usage

``` r
set_gestures_enabled(flags)
```

## Arguments

- flags:

  A non-negative integer.

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void SetGesturesEnabled(unsigned int flags);

## See also

Other Input — Touch & gestures:
[`get_gesture_detected()`](https://raylibr.jeroenjanssens.com/reference/get_gesture_detected.md),
[`get_gesture_drag_angle()`](https://raylibr.jeroenjanssens.com/reference/get_gesture_drag_angle.md),
[`get_gesture_drag_vector()`](https://raylibr.jeroenjanssens.com/reference/get_gesture_drag_vector.md),
[`get_gesture_hold_duration()`](https://raylibr.jeroenjanssens.com/reference/get_gesture_hold_duration.md),
[`get_gesture_pinch_angle()`](https://raylibr.jeroenjanssens.com/reference/get_gesture_pinch_angle.md),
[`get_gesture_pinch_vector()`](https://raylibr.jeroenjanssens.com/reference/get_gesture_pinch_vector.md),
[`get_touch_point_count()`](https://raylibr.jeroenjanssens.com/reference/get_touch_point_count.md),
[`get_touch_point_id()`](https://raylibr.jeroenjanssens.com/reference/get_touch_point_id.md),
[`get_touch_position()`](https://raylibr.jeroenjanssens.com/reference/get_touch_position.md),
[`get_touch_x()`](https://raylibr.jeroenjanssens.com/reference/get_touch_x.md),
[`get_touch_y()`](https://raylibr.jeroenjanssens.com/reference/get_touch_y.md),
[`is_gesture_detected()`](https://raylibr.jeroenjanssens.com/reference/is_gesture_detected.md)

## Examples

``` r
with_window({
  set_gestures_enabled(1L)   # tap gesture
})
```
