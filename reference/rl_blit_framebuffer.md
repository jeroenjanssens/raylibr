# Rl Blit Framebuffer

Rl Blit Framebuffer

## Usage

``` r
rl_blit_framebuffer(
  src_x,
  src_y,
  src_width,
  src_height,
  dst_x,
  dst_y,
  dst_width,
  dst_height,
  buffer_mask
)
```

## Arguments

- src_x:

  An integer.

- src_y:

  An integer.

- src_width:

  An integer.

- src_height:

  An integer.

- dst_x:

  An integer.

- dst_y:

  An integer.

- dst_width:

  An integer.

- dst_height:

  An integer.

- buffer_mask:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # Blit from default framebuffer (0) to itself - a no-op demonstration
  rl_bind_framebuffer(36008L, 0L)  # GL_READ_FRAMEBUFFER = 36008
  rl_bind_framebuffer(36009L, 0L)  # GL_DRAW_FRAMEBUFFER = 36009
  rl_blit_framebuffer(0L, 0L, 128L, 128L, 0L, 0L, 128L, 128L, 16384L)  # GL_COLOR_BUFFER_BIT
  rl_bind_framebuffer(36160L, 0L)  # GL_FRAMEBUFFER - restore
})
```
