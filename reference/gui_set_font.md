# Gui Set Font

Set gui custom font (global state).

## Usage

``` r
gui_set_font(font)
```

## Arguments

- font:

  A font.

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
[`gui_set_alpha()`](https://raylibr.jeroenjanssens.com/reference/gui_set_alpha.md),
[`gui_set_icon_scale()`](https://raylibr.jeroenjanssens.com/reference/gui_set_icon_scale.md),
[`gui_set_state()`](https://raylibr.jeroenjanssens.com/reference/gui_set_state.md),
[`gui_set_style()`](https://raylibr.jeroenjanssens.com/reference/gui_set_style.md),
[`gui_set_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_set_tooltip.md),
[`gui_unlock()`](https://raylibr.jeroenjanssens.com/reference/gui_unlock.md)

## Examples

``` r
with_window({
  font <- get_font_default()
  gui_set_font(font)
  img <- raylibr_screenshot(function() {
    gui_label(rectangle(50, 50, 400, 40), "Text rendered with custom font")
    gui_button(rectangle(50, 120, 200, 40), "Button")
  })
  gui_set_font(get_font_default())
  img
})
```
