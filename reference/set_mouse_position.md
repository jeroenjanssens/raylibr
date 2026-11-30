# Set Mouse Position

Set mouse position XY.

## Usage

``` r
set_mouse_position(x, y)
```

## Arguments

- x:

  An integer.

- y:

  An integer.

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void SetMousePosition(int x, int y);

## See also

Other Input — Mouse:
[`get_mouse_delta()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_delta.md),
[`get_mouse_position()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_position.md),
[`get_mouse_wheel_move()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_wheel_move.md),
[`get_mouse_wheel_move_v()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_wheel_move_v.md),
[`get_mouse_x()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_x.md),
[`get_mouse_y()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_y.md),
[`is_mouse_button_down()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_down.md),
[`is_mouse_button_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_pressed.md),
[`is_mouse_button_released()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_released.md),
[`is_mouse_button_up()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_up.md),
[`set_mouse_cursor()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_cursor.md),
[`set_mouse_offset()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_offset.md),
[`set_mouse_scale()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_scale.md)

## Examples

``` r
if (FALSE) { # interactive() && has_display()
with_window({
  set_mouse_position(100L, 100L)
})
}
```
