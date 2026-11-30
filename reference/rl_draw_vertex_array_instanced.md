# Rl Draw Vertex Array Instanced

Rl Draw Vertex Array Instanced

## Usage

``` r
rl_draw_vertex_array_instanced(offset, count, instances)
```

## Arguments

- offset:

  An integer.

- count:

  An integer.

- instances:

  An integer.

## Value

No return value, called for the side effect of drawing.

## Examples

``` r
with_window({
  vao <- rl_load_vertex_array()
  if (vao > 0L) {
    rl_enable_vertex_array(vao)
    rl_draw_vertex_array_instanced(0L, 0L, 1L)  # 0 vertices, 1 instance
    rl_disable_vertex_array()
    rl_unload_vertex_array(vao)
  }
})
```
