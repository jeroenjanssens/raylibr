# Gui Load Style

Load style file over global style variable (.rgs).

## Usage

``` r
gui_load_style(file_name)
```

## Arguments

- file_name:

  A string.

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
rgs <- tempfile(fileext = ".rgs")
writeLines(c(
  "# raygui style",
  "p 0 1 0x2f7486ff",
  "p 0 2 0xffffffff"
), rgs)
gui_load_style(rgs)
unlink(rgs)
img <- raylibr_screenshot(function() {
  gui_button(rectangle(50, 50, 200, 40), "Styled button")
  gui_label(rectangle(50, 120, 300, 30), "Custom style applied")
})
gui_load_style_default()
img
```
