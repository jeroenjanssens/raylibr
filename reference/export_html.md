# Export R script as webR HTML

Generate an HTML file that runs a raylibr R script in the browser using
webR. Input features (mouse, keyboard, audio) are auto-detected from the
R code.

## Usage

``` r
export_html(
  script,
  output = NULL,
  title = NULL,
  width = NULL,
  height = NULL,
  background = "#000",
  cursor = NULL
)
```

## Arguments

- script:

  Path to an R script file.

- output:

  Path for the output HTML file. Defaults to replacing the `.R`
  extension with `.html`.

- title:

  Page title. Auto-detected from
  [`init_window()`](https://raylibr.jeroenjanssens.com/reference/init_window.md)
  if not specified.

- width:

  Canvas width in pixels. Auto-detected from
  [`init_window()`](https://raylibr.jeroenjanssens.com/reference/init_window.md)
  if not specified.

- height:

  Canvas height in pixels. Auto-detected from
  [`init_window()`](https://raylibr.jeroenjanssens.com/reference/init_window.md)
  if not specified.

- background:

  CSS background color for the page.

- cursor:

  CSS cursor style for the canvas (e.g., `"crosshair"`, `"default"`).
  When `NULL` (the default), no cursor rule is emitted.

## Value

A single string, invisibly: the path of the HTML file that was written.
Also copies required JavaScript helper files (`coi-serviceworker.js`,
`raylibr-host.js`, `raylibr-audio.js`) to the output directory if they
are not already present.

## Details

The generated HTML expects a `repo/` subdirectory containing the raylibr
webR package built with `inst/wasm/build-webr.sh`.

Input features are detected by scanning the R code:

- Mouse position:
  [`get_mouse_position()`](https://raylibr.jeroenjanssens.com/reference/get_mouse_position.md),
  etc.

- Mouse buttons:
  [`is_mouse_button_down()`](https://raylibr.jeroenjanssens.com/reference/is_mouse_button_down.md),
  etc.

- Keyboard (one-shot):
  [`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md),
  [`is_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_key_pressed.md)

- Keyboard (held):
  [`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md)

- Text input:
  [`gui_text_box()`](https://raylibr.jeroenjanssens.com/reference/gui_text_box.md),
  [`get_char_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_char_pressed.md)

- Audio:
  [`init_audio_device()`](https://raylibr.jeroenjanssens.com/reference/init_audio_device.md),
  [`load_sound()`](https://raylibr.jeroenjanssens.com/reference/load_sound.md),
  etc.

Key mappings are built automatically from `key$...` references in the
script. The JavaScript keyboard handler includes a single-character
fallback so letter, digit, and punctuation keys work without explicit
map entries.

## See also

Other webR / Emscripten:
[`eval_js()`](https://raylibr.jeroenjanssens.com/reference/eval_js.md),
[`is_web()`](https://raylibr.jeroenjanssens.com/reference/is_web.md),
[`run_game_loop()`](https://raylibr.jeroenjanssens.com/reference/run_game_loop.md)

## Examples

``` r
script <- tempfile(fileext = ".R")
writeLines(c(
  'library(raylibr)',
  'init_window(400L, 300L, "Hello")',
  'while (!window_should_close()) {',
  '  begin_drawing()',
  '  clear_background("white")',
  '  draw_text("Hello, browser!", 100L, 140L, 20L, "black")',
  '  end_drawing()',
  '}',
  'close_window()'
), script)
out_dir <- file.path(tempdir(), "game")
dir.create(out_dir)
export_html(script, file.path(out_dir, "index.html"))
#> Wrote /tmp/RtmpLqsIKR/game/index.html
#> Serve with a local web server. A 'repo/' subdirectory with the raylibr webR package is required.
list.files(out_dir)
#> [1] "coi-serviceworker.js" "index.html"           "raylibr-audio.js"    
#> [4] "raylibr-host.js"     
unlink(c(script, out_dir), recursive = TRUE)
```
