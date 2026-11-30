# Rl Active Draw Buffers

Rl Active Draw Buffers

## Usage

``` r
rl_active_draw_buffers(count)
```

## Arguments

- count:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  rl_active_draw_buffers(1L)  # 1 draw buffer active (default)
})
```
