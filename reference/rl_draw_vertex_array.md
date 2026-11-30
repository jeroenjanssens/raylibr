# Rl Draw Vertex Array

Rl Draw Vertex Array

## Usage

``` r
rl_draw_vertex_array(offset, count)
```

## Arguments

- offset:

  An integer.

- count:

  An integer.

## Value

No return value, called for the side effect of drawing.

## Examples

``` r
with_window({
  vao <- rl_load_vertex_array()
  if (vao > 0L) {
    rl_enable_vertex_array(vao)
    rl_draw_vertex_array(0L, 0L)  # draw 0 vertices (no geometry loaded)
    rl_disable_vertex_array()
    rl_unload_vertex_array(vao)
  }
})
```
