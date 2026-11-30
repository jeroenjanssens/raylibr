# Is Key Pressed

Check if a key has been pressed once.

## Usage

``` r
is_key_pressed(key)
```

## Arguments

- key:

  An integer.

## Value

`TRUE` if `key` was pressed this frame (transition from up to down),
otherwise `FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool IsKeyPressed(int key);

## See also

Other Input — Keyboard:
[`get_char_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_char_pressed.md),
[`get_key_name()`](https://raylibr.jeroenjanssens.com/reference/get_key_name.md),
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
[`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md),
[`is_key_pressed_repeat()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed_repeat.md),
[`is_key_released()`](https://raylibr.jeroenjanssens.com/reference/is_key_released.md),
[`is_key_up()`](https://raylibr.jeroenjanssens.com/reference/is_key_up.md)

## Examples

``` r
is_key_pressed(0L)
#> [1] FALSE
```
