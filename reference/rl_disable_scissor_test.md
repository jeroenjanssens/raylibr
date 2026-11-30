# Rl Disable Scissor Test

Rl Disable Scissor Test

## Usage

``` r
rl_disable_scissor_test()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_enable_scissor_test()
  rl_scissor(80L, 80L, 240L, 140L)
  draw_rectangle(0L, 0L, 400L, 300L, "gold")
  rl_disable_scissor_test()
})
```
