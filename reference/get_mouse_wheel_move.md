# Get Mouse Wheel Move

Get mouse wheel movement for X or Y, whichever is larger.

## Usage

``` r
get_mouse_wheel_move()
```

## Value

A single number: the mouse wheel movement since the previous frame
(positive = up/forward), taking the axis with the larger absolute value.

## Note

This function has been auto-generated from the following Raylib function
definition:

    float GetMouseWheelMove(void);

## See also

Other Input — Mouse:
[`get_mouse_delta()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_delta.md),
[`get_mouse_position()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_position.md),
[`get_mouse_wheel_move_v()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_wheel_move_v.md),
[`get_mouse_x()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_x.md),
[`get_mouse_y()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_y.md),
[`is_mouse_button_down()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_down.md),
[`is_mouse_button_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_pressed.md),
[`is_mouse_button_released()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_released.md),
[`is_mouse_button_up()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_up.md),
[`set_mouse_cursor()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_cursor.md),
[`set_mouse_offset()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_offset.md),
[`set_mouse_position()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_position.md),
[`set_mouse_scale()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_scale.md)

## Examples

``` r
get_mouse_wheel_move()
#> [1] 0
```
