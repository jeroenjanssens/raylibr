# Rl Enable Vertex Buffer

Rl Enable Vertex Buffer

## Usage

``` r
rl_enable_vertex_buffer(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # VBOs are typically managed by raylib internally;
  # here we show the bind/unbind pattern with buffer ID 0 (no-op).
  rl_enable_vertex_buffer(0L)
  rl_disable_vertex_buffer()
})
```
