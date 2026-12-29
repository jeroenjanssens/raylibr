# Text Is Equal

Check if two text strings are equal.

## Usage

``` r
text_is_equal(text1, text2)
```

## Arguments

- text1:

  A string.

- text2:

  A string.

## Value

`TRUE` if `text1` and `text2` are identical (case-sensitive), otherwise
`FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool TextIsEqual(const char * text1, const char * text2);

## See also

Other Text & fonts:
[`draw_text()`](https://raylibr.jeroenjanssens.com/reference/draw_text.md),
[`draw_text_codepoint()`](https://raylibr.jeroenjanssens.com/reference/draw_text_codepoint.md),
[`draw_text_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_text_ex.md),
[`draw_text_pro()`](https://raylibr.jeroenjanssens.com/reference/draw_text_pro.md),
[`export_font_as_code()`](https://raylibr.jeroenjanssens.com/reference/export_font_as_code.md),
[`get_codepoint_count()`](https://raylibr.jeroenjanssens.com/reference/get_codepoint_count.md),
[`get_font_default()`](https://raylibr.jeroenjanssens.com/reference/get_font_default.md),
[`get_glyph_atlas_rec()`](https://raylibr.jeroenjanssens.com/reference/get_glyph_atlas_rec.md),
[`get_glyph_index()`](https://raylibr.jeroenjanssens.com/reference/get_glyph_index.md),
[`get_glyph_info()`](https://raylibr.jeroenjanssens.com/reference/get_glyph_info.md),
[`get_text_between()`](https://raylibr.jeroenjanssens.com/reference/get_text_between.md),
[`is_font_valid()`](https://raylibr.jeroenjanssens.com/reference/is_font_valid.md),
[`load_font()`](https://raylibr.jeroenjanssens.com/reference/load_font.md),
[`load_font_ex()`](https://raylibr.jeroenjanssens.com/reference/load_font_ex.md),
[`load_font_from_image()`](https://raylibr.jeroenjanssens.com/reference/load_font_from_image.md),
[`measure_text()`](https://raylibr.jeroenjanssens.com/reference/measure_text.md),
[`measure_text_ex()`](https://raylibr.jeroenjanssens.com/reference/measure_text_ex.md),
[`set_text_line_spacing()`](https://raylibr.jeroenjanssens.com/reference/set_text_line_spacing.md),
[`text_find_index()`](https://raylibr.jeroenjanssens.com/reference/text_find_index.md),
[`text_insert()`](https://raylibr.jeroenjanssens.com/reference/text_insert.md),
[`text_insert_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_insert_alloc.md),
[`text_length()`](https://raylibr.jeroenjanssens.com/reference/text_length.md),
[`text_remove_spaces()`](https://raylibr.jeroenjanssens.com/reference/text_remove_spaces.md),
[`text_replace()`](https://raylibr.jeroenjanssens.com/reference/text_replace.md),
[`text_replace_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_replace_alloc.md),
[`text_replace_between()`](https://raylibr.jeroenjanssens.com/reference/text_replace_between.md),
[`text_replace_between_alloc()`](https://raylibr.jeroenjanssens.com/reference/text_replace_between_alloc.md),
[`text_subtext()`](https://raylibr.jeroenjanssens.com/reference/text_subtext.md),
[`text_to_camel()`](https://raylibr.jeroenjanssens.com/reference/text_to_camel.md),
[`text_to_float()`](https://raylibr.jeroenjanssens.com/reference/text_to_float.md),
[`text_to_integer()`](https://raylibr.jeroenjanssens.com/reference/text_to_integer.md),
[`text_to_lower()`](https://raylibr.jeroenjanssens.com/reference/text_to_lower.md),
[`text_to_pascal()`](https://raylibr.jeroenjanssens.com/reference/text_to_pascal.md),
[`text_to_snake()`](https://raylibr.jeroenjanssens.com/reference/text_to_snake.md),
[`text_to_upper()`](https://raylibr.jeroenjanssens.com/reference/text_to_upper.md),
[`unload_font()`](https://raylibr.jeroenjanssens.com/reference/unload_font.md)

## Examples

``` r
text_is_equal("raylib", "raylib")
#> [1] TRUE
text_is_equal("raylib", "Raylib")
#> [1] FALSE
```
