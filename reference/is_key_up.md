# Is Key Up

Check if a key is NOT being pressed.

## Usage

``` r
is_key_up(key)
```

## Arguments

- key:

  An integer.

## Value

`TRUE` if `key` is not currently being pressed, otherwise `FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool IsKeyUp(int key);

## See also

Other Input — Keyboard:
[`get_char_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_char_pressed.md),
[`get_key_name()`](https://raylibr.jeroenjanssens.com/reference/get_key_name.md),
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
[`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md),
[`is_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed.md),
[`is_key_pressed_repeat()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed_repeat.md),
[`is_key_released()`](https://raylibr.jeroenjanssens.com/reference/is_key_released.md)

## Examples

``` r
is_key_up(0L)
#> [1] FALSE
```
