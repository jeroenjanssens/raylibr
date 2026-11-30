# Hide Cursor

Hides cursor.

## Usage

``` r
hide_cursor()
```

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void HideCursor(void);

## See also

Other Input — Cursor:
[`disable_cursor()`](https://raylibr.jeroenjanssens.com/reference/disable_cursor.md),
[`enable_cursor()`](https://raylibr.jeroenjanssens.com/reference/enable_cursor.md),
[`is_cursor_hidden()`](https://raylibr.jeroenjanssens.com/reference/is_cursor_hidden.md),
[`is_cursor_on_screen()`](https://raylibr.jeroenjanssens.com/reference/is_cursor_on_screen.md),
[`show_cursor()`](https://raylibr.jeroenjanssens.com/reference/show_cursor.md)

## Examples

``` r
with_window({
  hide_cursor()
  show_cursor()
})
```
