# Is Mouse Button Down

Check if a mouse button is being pressed.

## Usage

``` r
is_mouse_button_down(button)
```

## Arguments

- button:

  An integer.

## Value

`TRUE` if `button` is currently held down, otherwise `FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool IsMouseButtonDown(int button);

## See also

Other Input — Mouse:
[`get_mouse_delta()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_delta.md),
[`get_mouse_position()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_position.md),
[`get_mouse_wheel_move()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_wheel_move.md),
[`get_mouse_wheel_move_v()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_wheel_move_v.md),
[`get_mouse_x()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_x.md),
[`get_mouse_y()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_y.md),
[`is_mouse_button_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_pressed.md),
[`is_mouse_button_released()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_released.md),
[`is_mouse_button_up()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_up.md),
[`set_mouse_cursor()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_cursor.md),
[`set_mouse_offset()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_offset.md),
[`set_mouse_position()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_position.md),
[`set_mouse_scale()`](https://raylibr.jeroenjanssens.com/reference/set_mouse_scale.md)

## Examples

``` r
is_mouse_button_down(0L)
#> [1] FALSE
```
