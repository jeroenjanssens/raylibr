# Evaluate JavaScript

Evaluates JavaScript in the browser page when R runs in webR. On the
desktop it gives an error.

## Usage

``` r
eval_js(script)
```

## Arguments

- script:

  Character string of JavaScript to evaluate.

## Value

A single string: the result of the JavaScript expression, converted to a
string.

## See also

Other webR / Emscripten:
[`export_html()`](https://raylibr.jeroenjanssens.com/reference/export_html.md),
[`is_web()`](https://raylibr.jeroenjanssens.com/reference/is_web.md),
[`run_game_loop()`](https://raylibr.jeroenjanssens.com/reference/run_game_loop.md)

## Examples

``` r
if (FALSE) { # is_web()
eval_js("document.title")
}
```
