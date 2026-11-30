# Disable Cursor

Disables cursor (lock cursor).

## Usage

``` r
disable_cursor()
```

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void DisableCursor(void);

## See also

Other Input — Cursor:
[`enable_cursor()`](https://raylibr.jeroenjanssens.com/reference/enable_cursor.md),
[`hide_cursor()`](https://raylibr.jeroenjanssens.com/reference/hide_cursor.md),
[`is_cursor_hidden()`](https://raylibr.jeroenjanssens.com/reference/is_cursor_hidden.md),
[`is_cursor_on_screen()`](https://raylibr.jeroenjanssens.com/reference/is_cursor_on_screen.md),
[`show_cursor()`](https://raylibr.jeroenjanssens.com/reference/show_cursor.md)

## Examples

``` r
with_window({
  disable_cursor()
  enable_cursor()
})
```
