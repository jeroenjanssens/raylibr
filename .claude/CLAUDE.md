# raylibr Development Guide

## Project overview

`raylibr` is an R package that wraps Raylib 6.2 via Rcpp. Most of the C++ and R code is auto-generated from `data-raw/raylib_api.json` by `data-raw/generate.R`.

## Code generation

After editing `data-raw/generate.R` or `data-raw/raylib_api.json`, regenerate all bindings:

```r
Rscript data-raw/generate.R
Rscript -e 'Rcpp::compileAttributes()'
Rscript -e 'roxygen2::roxygenise()'
```

Generated files (do not edit by hand):
- `src/structs.cpp`, `src/{core,shapes,textures,text,models,audio}.cpp`
- `R/functions.R`, `R/enums.R`, per-struct R files
- `R/families.R` — the "See also" lists, one per section of the reference index in `_pkgdown.yml` (shown in HTML and text help, not in the PDF manual)
- `inst/include/raylibr_types.h`

When a new Raylib version renames or reorders parameters, the R functions keep their argument names and order: add the function to `renamed_params` or `reordered_params` in `data-raw/generate.R`.

Inputs of the generator besides the API JSON files:
- `data-raw/examples/<name>.R` — the example of each generated function that can't be generated (most of them). The first line can be `# examplesIf: <condition>` (usually `has_display()`, for examples that open a window or audio device) or `# same as: <other name>`. Generation stops if a function has no runnable example or a file matches no function. `Rscript data-raw/check_examples.R [names]` runs them one by one with `RAYLIBR_GL=true` and reports failures and leftovers (open windows, files written, changed state); R CMD check runs them all in one session.
- `data-raw/return_values.csv` — the `@return` text (structure and meaning) of every generated function that returns a value. Functions returning `void` get a text based on their name. Generation stops if a text is missing or unused.

CRAN requires runnable examples (no `if (FALSE)` or `\dontrun`), only exported functions in examples (no `:::`), `\value` on every function's help page, and no `<<-` (also not in demos and `inst/examples`). `tests/testthat/test-docs.R` checks the first three. Examples must not download anything (use `inst/extdata/beep.wav`, generated images and meshes, and `tempfile()`), and must leave no state behind.

Hand-maintained files:
- `src/types.cpp` — Vector2/3/4, RaylibMatrix, Color conversions
- `src/rcolors.cpp` — R color name map
- `src/web.cpp` — Emscripten/webR bridge
- `src/image_checks.cpp` — Checks for the functions that change an image in place (`Image *`), where Raylib would crash R; `image_checks` in `data-raw/generate.R` says which function uses which
- `src/init.cpp` — Makes R only accept registered symbols in `.Call()` (runs when the library is loaded)
- `src/log.cpp` — Sends Raylib's log through R's console (set up in `.onLoad()`)
- `R/extra.R` — Manual wrappers (set_shader_value, load_font_ex, run_game_loop, etc.)
- `R/is.R` — Type predicates

## Building

The package bundles Raylib source in `inst/raylib-6.2-minimal.tar.gz`. It's extracted and compiled during `R CMD INSTALL`. If you get stale build artifacts, delete `src/raylib_built` and reinstall.

## Testing

```r
Rscript -e 'testthat::test_local()'
```

Tests that open a window use `skip_if_no_gl()` (`tests/testthat/helper-gl.R`): they run locally on a desktop, skip on CRAN and CI, and always run with `RAYLIBR_GL=true` (CI sets this after starting Xvfb or installing Mesa).

## Website

Examples and guides only render images when `has_display()` is `TRUE`, which in non-interactive sessions requires `RAYLIBR_GL=true`:

```r
RAYLIBR_GL=true RAYLIBR_ASSETS=$PWD/assets Rscript -e 'pkgdown::build_site()'
```

## Demo assets

Textures, fonts, sounds, shaders and the model used by the demos live in `assets/`, which is not part of the package (CRAN's size limit). `raylibr_resource()` downloads them on first use into `tools::R_user_dir("raylibr", "cache")`, or reads them from `RAYLIBR_ASSETS` if set. `inst/assets.txt` lists every file in `assets/`; update it when adding or removing assets (a test checks this). The webR build bundles `assets/` into the webR package.

## Key design decisions

- snake_case function names (auto-converted from PascalCase)
- R numeric vectors as Raylib Vector2/3/4
- R color names work anywhere a color is expected
- Split C++ files for parallel compilation
- webR: `run_game_loop()` provides callback-based loop for Emscripten
