# Is Key Pressed Repeat

Check if a key has been pressed again.

## Usage

``` r
is_key_pressed_repeat(key)
```

## Arguments

- key:

  An integer.

## Value

`TRUE` if `key` was pressed or is being held long enough to auto-repeat
this frame, otherwise `FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool IsKeyPressedRepeat(int key);

## See also

Other Input — Keyboard:
[`get_char_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_char_pressed.md),
[`get_key_name()`](https://raylibr.jeroenjanssens.com/reference/get_key_name.md),
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
[`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md),
[`is_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed.md),
[`is_key_released()`](https://raylibr.jeroenjanssens.com/reference/is_key_released.md),
[`is_key_up()`](https://raylibr.jeroenjanssens.com/reference/is_key_up.md)

## Examples

``` r
is_key_pressed_repeat(0L)
#> [1] FALSE
```
