# Export Font As Code

Export font as code file, returns true on success.

## Usage

``` r
export_font_as_code(font, file_name)
```

## Arguments

- font:

  A font.

- file_name:

  A string.

## Value

`TRUE` if `font` was exported successfully as a C code header file to
`file_name`, otherwise `FALSE`.

## Note

This function has been auto-generated from the following Raylib function
definition:

    bool ExportFontAsCode(Font font, const char * fileName);

## See also

Other Text & fonts:
[`draw_text()`](https://raylibr.jeroenjanssens.com/reference/draw_text.md),
[`draw_text_codepoint()`](https://raylibr.jeroenjanssens.com/reference/draw_text_codepoint.md),
[`draw_text_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_text_ex.md),
[`draw_text_pro()`](https://raylibr.jeroenjanssens.com/reference/draw_text_pro.md),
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
[`text_is_equal()`](https://raylibr.jeroenjanssens.com/reference/text_is_equal.md),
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
with_window({
  # A sprite font with the letters A to Z (see load_font_from_image())
  sheet <- raylibr_screenshot(function() {
    clear_background("magenta")
    for (i in 1:26) {
      x <- 4L + (i - 1L) * 22L
      draw_rectangle(x, 4L, 18L, 24L, "black")
      draw_text(LETTERS[i], x + 3L, 6L, 20L, "yellow")
    }
  })
  font <- load_font_from_image(sheet, "magenta", 65L)
  # Write the font as C code, to embed it in a C program
  header <- tempfile(fileext = ".h")
  export_font_as_code(font, header)
  code <- readLines(header)
  unload_font(font)
  unload_image(sheet)
  unlink(header)
  head(code, 12)
})
#>  [1] "////////////////////////////////////////////////////////////////////////////////////////"
#>  [2] "//                                                                                    //"
#>  [3] "// FontAsCode exporter v1.0 - Font data exported as an array of bytes                 //"
#>  [4] "//                                                                                    //"
#>  [5] "// more info and bugs-report:  github.com/raysan5/raylib                              //"
#>  [6] "// feedback and support:       ray[at]raylib.com                                      //"
#>  [7] "//                                                                                    //"
#>  [8] "// Copyright (c) 2018-2026 Ramon Santamaria (@raysan5)                                //"
#>  [9] "//                                                                                    //"
#> [10] "// ---------------------------------------------------------------------------------- //"
#> [11] "//                                                                                    //"
#> [12] "// TODO: Fill the information and license of the exported font here:                  //"
```
