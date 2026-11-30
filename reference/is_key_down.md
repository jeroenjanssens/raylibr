# Is Key Down

Check if a key is being pressed.

## Usage

``` r
is_key_down(key)
```

## Arguments

- key:

  An integer.

## Value

`TRUE` if `key` is currently held down, otherwise `FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool IsKeyDown(int key);

## See also

Other Input — Keyboard:
[`get_char_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_char_pressed.md),
[`get_key_name()`](https://raylibr.jeroenjanssens.com/reference/get_key_name.md),
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
[`is_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed.md),
[`is_key_pressed_repeat()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed_repeat.md),
[`is_key_released()`](https://raylibr.jeroenjanssens.com/reference/is_key_released.md),
[`is_key_up()`](https://raylibr.jeroenjanssens.com/reference/is_key_up.md)

## Examples

``` r
is_key_down(0L)
#> [1] FALSE
```
