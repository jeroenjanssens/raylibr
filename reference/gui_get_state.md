# Gui Get State

Get gui state (global state).

## Usage

``` r
gui_get_state()
```

## Value

A single integer: the current raygui interaction state (0 = normal, 1 =
focused, 2 = pressed, 3 = disabled).

## See also

Other raygui — State & style:
[`gui_disable()`](https://raylibr.jeroenjanssens.com/reference/gui_disable.md),
[`gui_disable_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_disable_tooltip.md),
[`gui_draw_icon()`](https://raylibr.jeroenjanssens.com/reference/gui_draw_icon.md),
[`gui_enable()`](https://raylibr.jeroenjanssens.com/reference/gui_enable.md),
[`gui_enable_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_enable_tooltip.md),
[`gui_get_font()`](https://raylibr.jeroenjanssens.com/reference/gui_get_font.md),
[`gui_get_style()`](https://raylibr.jeroenjanssens.com/reference/gui_get_style.md),
[`gui_get_text_width()`](https://raylibr.jeroenjanssens.com/reference/gui_get_text_width.md),
[`gui_is_locked()`](https://raylibr.jeroenjanssens.com/reference/gui_is_locked.md),
[`gui_load_style()`](https://raylibr.jeroenjanssens.com/reference/gui_load_style.md),
[`gui_load_style_default()`](https://raylibr.jeroenjanssens.com/reference/gui_load_style_default.md),
[`gui_lock()`](https://raylibr.jeroenjanssens.com/reference/gui_lock.md),
[`gui_set_alpha()`](https://raylibr.jeroenjanssens.com/reference/gui_set_alpha.md),
[`gui_set_font()`](https://raylibr.jeroenjanssens.com/reference/gui_set_font.md),
[`gui_set_icon_scale()`](https://raylibr.jeroenjanssens.com/reference/gui_set_icon_scale.md),
[`gui_set_state()`](https://raylibr.jeroenjanssens.com/reference/gui_set_state.md),
[`gui_set_style()`](https://raylibr.jeroenjanssens.com/reference/gui_set_style.md),
[`gui_set_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_set_tooltip.md),
[`gui_unlock()`](https://raylibr.jeroenjanssens.com/reference/gui_unlock.md)

## Examples

``` r
gui_get_state()
#> [1] 0
```
