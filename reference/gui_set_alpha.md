# Gui Set Alpha

Set gui controls alpha (global state), alpha goes from 0.0f to 1.0f.

## Usage

``` r
gui_set_alpha(alpha)
```

## Arguments

- alpha:

  A number.

## Value

No return value, called for side effects.

## See also

Other raygui — State & style:
[`gui_disable()`](https://raylibr.jeroenjanssens.com/reference/gui_disable.md),
[`gui_disable_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_disable_tooltip.md),
[`gui_draw_icon()`](https://raylibr.jeroenjanssens.com/reference/gui_draw_icon.md),
[`gui_enable()`](https://raylibr.jeroenjanssens.com/reference/gui_enable.md),
[`gui_enable_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_enable_tooltip.md),
[`gui_get_font()`](https://raylibr.jeroenjanssens.com/reference/gui_get_font.md),
[`gui_get_state()`](https://raylibr.jeroenjanssens.com/reference/gui_get_state.md),
[`gui_get_style()`](https://raylibr.jeroenjanssens.com/reference/gui_get_style.md),
[`gui_get_text_width()`](https://raylibr.jeroenjanssens.com/reference/gui_get_text_width.md),
[`gui_is_locked()`](https://raylibr.jeroenjanssens.com/reference/gui_is_locked.md),
[`gui_load_style()`](https://raylibr.jeroenjanssens.com/reference/gui_load_style.md),
[`gui_load_style_default()`](https://raylibr.jeroenjanssens.com/reference/gui_load_style_default.md),
[`gui_lock()`](https://raylibr.jeroenjanssens.com/reference/gui_lock.md),
[`gui_set_font()`](https://raylibr.jeroenjanssens.com/reference/gui_set_font.md),
[`gui_set_icon_scale()`](https://raylibr.jeroenjanssens.com/reference/gui_set_icon_scale.md),
[`gui_set_state()`](https://raylibr.jeroenjanssens.com/reference/gui_set_state.md),
[`gui_set_style()`](https://raylibr.jeroenjanssens.com/reference/gui_set_style.md),
[`gui_set_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_set_tooltip.md),
[`gui_unlock()`](https://raylibr.jeroenjanssens.com/reference/gui_unlock.md)

## Examples

``` r
raylibr_screenshot(function() {
  gui_set_alpha(0.4)
  gui_button(rectangle(50, 50, 200, 40), "Faded out")
  gui_set_alpha(1)
  gui_button(rectangle(50, 120, 200, 40), "Full opacity")
})
```
