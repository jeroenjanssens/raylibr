# Get Key Name

Get name of a QWERTY key on the current keyboard layout (eg returns
string 'q' for KEY_A on an AZERTY keyboard).

## Usage

``` r
get_key_name(key)
```

## Arguments

- key:

  An integer.

## Value

A single string: the name of `key` on the current keyboard layout (e.g.
"q" for `key$a` on an AZERTY keyboard), or `NULL` for keys without a
printable character, such as Enter.

## Note

This function has been auto-generated from the following Raylib function
definition:

    const char * GetKeyName(int key);

## See also

Other Input — Keyboard:
[`get_char_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_char_pressed.md),
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
[`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md),
[`is_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed.md),
[`is_key_pressed_repeat()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed_repeat.md),
[`is_key_released()`](https://raylibr.jeroenjanssens.com/reference/is_key_released.md),
[`is_key_up()`](https://raylibr.jeroenjanssens.com/reference/is_key_up.md)

## Examples

``` r
with_window({
  # The name depends on the keyboard layout
  print(get_key_name(key$a))
  print(get_key_name(key$slash))
  # Keys without a printable character have no name
  get_key_name(key$enter)
})
#> [1] "a"
#> [1] "/"
#> NULL
```
