# Get Char Pressed

Get char pressed (unicode), call it multiple times for chars queued,
returns 0 when the queue is empty.

## Usage

``` r
get_char_pressed()
```

## Value

A single integer: the Unicode codepoint of the next character in the
pressed-character queue, or 0 if the queue is empty. Call repeatedly to
drain the queue.

## Note

This function has been auto-generated from the following Raylib function
definition:

    int GetCharPressed(void);

## See also

Other Input — Keyboard:
[`get_key_name()`](https://raylibr.jeroenjanssens.com/reference/get_key_name.md),
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
[`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md),
[`is_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed.md),
[`is_key_pressed_repeat()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed_repeat.md),
[`is_key_released()`](https://raylibr.jeroenjanssens.com/reference/is_key_released.md),
[`is_key_up()`](https://raylibr.jeroenjanssens.com/reference/is_key_up.md)

## Examples

``` r
get_char_pressed()
#> [1] 0
```
