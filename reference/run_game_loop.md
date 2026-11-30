# Run game loop

Portable game loop that works on both desktop and web (webR/Emscripten).
On desktop, runs a standard while loop. On web, registers a callback
with `emscripten_set_main_loop` so the browser event loop stays
responsive.

## Usage

``` r
run_game_loop(update_fn, init_fn = NULL, cleanup_fn = NULL)
```

## Arguments

- update_fn:

  A function called once per frame. Should contain
  [`begin_drawing()`](https://raylibr.jeroenjanssens.com/reference/begin_drawing.md)/[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md)
  calls.

- init_fn:

  Optional function called once before the loop starts.

- cleanup_fn:

  Optional function called after the loop ends (e.g., to call
  [`close_window()`](https://raylibr.jeroenjanssens.com/reference/close_window.md)).

## Value

No return value, called for the side effect of running the game loop. On
the desktop it returns when the window is closed; on the web it returns
immediately and the browser calls `update_fn` once per frame.

## Details

To keep state between frames, store it in an environment, as in the
example, rather than assigning to variables outside the functions.

## See also

Other webR / Emscripten:
[`eval_js()`](https://raylibr.jeroenjanssens.com/reference/eval_js.md),
[`export_html()`](https://raylibr.jeroenjanssens.com/reference/export_html.md),
[`is_web()`](https://raylibr.jeroenjanssens.com/reference/is_web.md)

## Examples

``` r
if (FALSE) { # interactive() && has_display()
# Opens a window; close it to end the loop
state <- new.env()
state$x <- 0
run_game_loop(
  init_fn = function() {
    init_window(800L, 450L, "Game")
    set_target_fps(60L)
  },
  update_fn = function() {
    state$x <- (state$x + 4) %% 800
    begin_drawing()
    clear_background("white")
    draw_circle(as.integer(state$x), 225L, 40, "red")
    end_drawing()
  },
  cleanup_fn = function() close_window()
)
}
```
