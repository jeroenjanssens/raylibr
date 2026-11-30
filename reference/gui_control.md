# Gui Control

Enum values for `gui_control`.

## Usage

``` r
gui_control
```

## Format

A named list of 16 integers: the raygui values of the names in the
table.

## Details

|               |       |
|---------------|-------|
| Name          | Value |
| `default`     | 0     |
| `label`       | 1     |
| `button`      | 2     |
| `toggle`      | 3     |
| `slider`      | 4     |
| `progressbar` | 5     |
| `checkbox`    | 6     |
| `combobox`    | 7     |
| `dropdownbox` | 8     |
| `textbox`     | 9     |
| `valuebox`    | 10    |
| `tabbar`      | 11    |
| `listview`    | 12    |
| `colorpicker` | 13    |
| `scrollbar`   | 14    |
| `statusbar`   | 15    |

## See also

Other raygui — Enums:
[`gui_check_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_check_box_property.md),
[`gui_color_picker_property`](https://raylibr.jeroenjanssens.com/reference/gui_color_picker_property.md),
[`gui_combo_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_combo_box_property.md),
[`gui_control_property`](https://raylibr.jeroenjanssens.com/reference/gui_control_property.md),
[`gui_default_property`](https://raylibr.jeroenjanssens.com/reference/gui_default_property.md),
[`gui_dropdown_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_dropdown_box_property.md),
[`gui_icon`](https://raylibr.jeroenjanssens.com/reference/gui_icon.md),
[`gui_list_view_property`](https://raylibr.jeroenjanssens.com/reference/gui_list_view_property.md),
[`gui_progress_bar_property`](https://raylibr.jeroenjanssens.com/reference/gui_progress_bar_property.md),
[`gui_result`](https://raylibr.jeroenjanssens.com/reference/gui_result.md),
[`gui_scroll_bar_property`](https://raylibr.jeroenjanssens.com/reference/gui_scroll_bar_property.md),
[`gui_slider_property`](https://raylibr.jeroenjanssens.com/reference/gui_slider_property.md),
[`gui_state`](https://raylibr.jeroenjanssens.com/reference/gui_state.md),
[`gui_tab_bar_property`](https://raylibr.jeroenjanssens.com/reference/gui_tab_bar_property.md),
[`gui_text_alignment`](https://raylibr.jeroenjanssens.com/reference/gui_text_alignment.md),
[`gui_text_alignment_vertical`](https://raylibr.jeroenjanssens.com/reference/gui_text_alignment_vertical.md),
[`gui_text_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_text_box_property.md),
[`gui_text_wrap_mode`](https://raylibr.jeroenjanssens.com/reference/gui_text_wrap_mode.md),
[`gui_toggle_property`](https://raylibr.jeroenjanssens.com/reference/gui_toggle_property.md),
[`gui_value_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_value_box_property.md)

## Examples

``` r
gui_control$default
#> [1] 0
gui_control$combobox
#> [1] 7
gui_control$statusbar
#> [1] 15
```
