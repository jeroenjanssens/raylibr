# Rl Check Render Batch Limit

Rl Check Render Batch Limit

## Usage

``` r
rl_check_render_batch_limit(v_count)
```

## Arguments

- v_count:

  An integer.

## Value

`TRUE` if the internal render batch was flushed because adding `v_count`
more vertices would overflow the buffer, otherwise `FALSE`.

## Examples

``` r
with_window({
  rl_check_render_batch_limit(3L)  # FALSE: 3 vertices well within batch
})
#> [1] FALSE
```
