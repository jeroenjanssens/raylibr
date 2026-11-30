# Rl Get Matrix Transform

Rl Get Matrix Transform

## Usage

``` r
rl_get_matrix_transform()
```

## Value

A 4 x 4 numeric matrix: the current transform matrix from the rlgl
internal state.

## Examples

``` r
with_window({
  rl_get_matrix_transform()
})
#>      [,1] [,2] [,3] [,4]
#> [1,]    1    0    0    0
#> [2,]    0    1    0    0
#> [3,]    0    0    1    0
#> [4,]    0    0    0    1
```
