# Tetris

A Tetris clone built entirely in R, following the modern guideline
rules: a 7-bag randomizer, SRS rotation with wall kicks, a ghost piece,
hold, lock delay, and gravity that speeds up every ten lines. The
playfield is an integer matrix, so collision checks and line clears are
plain matrix indexing (`board[cells]`,
[`rowSums()`](https://rdrr.io/r/base/colSums.html)), and every cell on
the board is drawn with a single vectorized
[`draw_rectangle()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle.md)
call. It demonstrates combining
[`get_key_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_key_pressed.md)
for one-shot actions with
[`is_key_down()`](https://raylibr.jeroenjanssens.com/reference/is_key_down.md)
for held keys (delayed auto shift and soft drop), frame-rate independent
timing with
[`get_frame_time()`](https://raylibr.jeroenjanssens.com/reference/get_frame_time.md),
and [`fade()`](https://raylibr.jeroenjanssens.com/reference/fade.md) for
semi-transparent overlays.

![Tetris gameplay](../reference/figures/raylibr-demo-tetris.gif)

Tetris gameplay

## Try it

Click the canvas to focus it.

| Key          | Action                  |
|--------------|-------------------------|
| Left / Right | Move                    |
| Down         | Soft drop               |
| Space        | Hard drop               |
| Up / X       | Rotate clockwise        |
| Z            | Rotate counterclockwise |
| C            | Hold                    |
| P            | Pause                   |
| Enter        | Restart after game over |

## Run

``` r

demo("tetris", package = "raylibr")
```

## Source code

``` r

library(raylibr)

cols <- 10
rows <- 20
hidden <- 2
scale <- 30
window_size <- c(510, 600)

pieces <- list(
  I = matrix(c(0, 0, 0, 0,
               1, 1, 1, 1,
               0, 0, 0, 0,
               0, 0, 0, 0), 4, byrow = TRUE),
  O = matrix(c(1, 1,
               1, 1), 2, byrow = TRUE),
  T = matrix(c(0, 1, 0,
               1, 1, 1,
               0, 0, 0), 3, byrow = TRUE),
  S = matrix(c(0, 1, 1,
               1, 1, 0,
               0, 0, 0), 3, byrow = TRUE),
  Z = matrix(c(1, 1, 0,
               0, 1, 1,
               0, 0, 0), 3, byrow = TRUE),
  J = matrix(c(1, 0, 0,
               1, 1, 1,
               0, 0, 0), 3, byrow = TRUE),
  L = matrix(c(0, 0, 1,
               1, 1, 1,
               0, 0, 0), 3, byrow = TRUE)
)

piece_colors <- c("cyan", "gold", "mediumorchid", "limegreen",
            "red", "royalblue", "darkorange")

# SRS wall kicks as (x, y) offsets with y pointing up, keyed by "from>to"
kick <- function(...) matrix(c(...), ncol = 2, byrow = TRUE)
kicks_jlstz <- list(
  "0>1" = kick(0, 0, -1, 0, -1,  1, 0, -2, -1, -2),
  "1>0" = kick(0, 0,  1, 0,  1, -1, 0,  2,  1,  2),
  "1>2" = kick(0, 0,  1, 0,  1, -1, 0,  2,  1,  2),
  "2>1" = kick(0, 0, -1, 0, -1,  1, 0, -2, -1, -2),
  "2>3" = kick(0, 0,  1, 0,  1,  1, 0, -2,  1, -2),
  "3>2" = kick(0, 0, -1, 0, -1, -1, 0,  2, -1,  2),
  "3>0" = kick(0, 0, -1, 0, -1, -1, 0,  2, -1,  2),
  "0>3" = kick(0, 0,  1, 0,  1,  1, 0, -2,  1, -2)
)
kicks_i <- list(
  "0>1" = kick(0, 0, -2, 0,  1, 0, -2, -1,  1,  2),
  "1>0" = kick(0, 0,  2, 0, -1, 0,  2,  1, -1, -2),
  "1>2" = kick(0, 0, -1, 0,  2, 0, -1,  2,  2, -1),
  "2>1" = kick(0, 0,  1, 0, -2, 0,  1, -2, -2,  1),
  "2>3" = kick(0, 0,  2, 0, -1, 0,  2,  1, -1, -2),
  "3>2" = kick(0, 0, -2, 0,  1, 0, -2, -1,  1,  2),
  "3>0" = kick(0, 0,  1, 0, -2, 0,  1, -2, -2,  1),
  "0>3" = kick(0, 0, -1, 0,  2, 0, -1,  2,  2, -1)
)

line_points <- c(100, 300, 500, 800)

# The state of the game, which the functions below update
game <- new.env()

rotate_cw  <- function(m) t(m[nrow(m):1, , drop = FALSE])
rotate_ccw <- function(m) t(m)[ncol(m):1, , drop = FALSE]

# Board coordinates (row, col) of the cells occupied by a piece
cells <- function(p) {
  rc <- which(p$shape == 1, arr.ind = TRUE)
  cbind(rc[, 1] + p$pos[1] - 1, rc[, 2] + p$pos[2] - 1)
}

fits <- function(p) {
  rc <- cells(p)
  all(rc[, 1] >= 1 & rc[, 1] <= nrow(game$board) &
      rc[, 2] >= 1 & rc[, 2] <= cols) && all(game$board[rc] == 0)
}

moved <- function(p, drow, dcol) {
  p$pos <- p$pos + c(drow, dcol)
  p
}

spawn <- function(type) {
  # Put the top of the piece on the first visible row
  shape <- pieces[[type]]
  first <- min(which(rowSums(shape) > 0))
  list(type = type, shape = shape, rot = 0,
       pos = c(hidden + 2 - first, if (ncol(shape) == 2) 5 else 4))
}

next_piece <- function() {
  if (length(game$queue) < 4) game$queue <- c(game$queue, sample(7))
  type <- game$queue[1]
  game$queue <- game$queue[-1]
  game$piece <- spawn(type)
  game$can_hold <- TRUE
  game$lock_timer <- 0
  game$lock_resets <- 0
  if (!fits(game$piece)) game$game_over <- TRUE
}

try_move <- function(drow, dcol) {
  candidate <- moved(game$piece, drow, dcol)
  if (!fits(candidate)) return(FALSE)
  game$piece <- candidate
  TRUE
}

try_rotate <- function(dir) {
  if (game$piece$type == 2) return(FALSE)
  to <- (game$piece$rot + dir) %% 4
  candidate <- game$piece
  candidate$shape <- if (dir == 1) rotate_cw(game$piece$shape) else rotate_ccw(game$piece$shape)
  candidate$rot <- to
  table <- if (game$piece$type == 1) kicks_i else kicks_jlstz
  offsets <- table[[paste0(game$piece$rot, ">", to)]]
  for (i in seq_len(nrow(offsets))) {
    kicked <- moved(candidate, -offsets[i, 2], offsets[i, 1])
    if (fits(kicked)) {
      game$piece <- kicked
      return(TRUE)
    }
  }
  FALSE
}

# Moving or rotating a resting piece postpones locking, at most 15 times
reset_lock <- function() {
  if (game$lock_resets < 15) {
    game$lock_timer <- 0
    game$lock_resets <- game$lock_resets + 1
  }
}

ghost <- function() {
  g <- game$piece
  while (fits(moved(g, 1, 0))) g <- moved(g, 1, 0)
  g
}

lock_piece <- function() {
  game$board[cells(game$piece)] <- game$piece$type
  game$piece <- NULL
  game$clearing <- which(rowSums(game$board != 0) == cols)
  if (length(game$clearing) > 0) {
    game$clear_timer <- 0.15
  } else {
    next_piece()
  }
}

clear_lines <- function() {
  n <- length(game$clearing)
  game$board <- rbind(matrix(0L, n, cols), game$board[-game$clearing, , drop = FALSE])
  game$score <- game$score + line_points[n] * game$level
  game$lines_cleared <- game$lines_cleared + n
  game$level <- game$lines_cleared %/% 10 + 1
  game$clearing <- integer(0)
  next_piece()
}

hold_piece <- function() {
  if (!game$can_hold) return()
  type <- game$piece$type
  if (is.na(game$held)) {
    next_piece()
  } else {
    game$piece <- spawn(game$held)
    game$lock_timer <- 0
    game$lock_resets <- 0
    if (!fits(game$piece)) game$game_over <- TRUE
  }
  game$held <- type
  game$can_hold <- FALSE
}

# Seconds per row, levelling off at level 20
gravity <- function() {
  l <- min(game$level, 20)
  (0.8 - (l - 1) * 0.007)^(l - 1)
}

new_game <- function() {
  game$board <- matrix(0L, rows + hidden, cols)
  game$queue <- sample(7)
  game$held <- NA
  game$score <- 0
  game$lines_cleared <- 0
  game$level <- 1
  game$fall_progress <- 0
  game$das_dir <- 0
  game$das_timer <- 0
  game$clearing <- integer(0)
  game$clear_timer <- 0
  game$game_over <- FALSE
  game$paused <- FALSE
  next_piece()
}

# Drawing ------------------------------------------------------------------

draw_cells <- function(rc, color, x0 = 0, y0 = -hidden * scale, size = scale) {
  if (length(rc) == 0) return()
  draw_rectangle(x0 + (rc[, 2] - 1) * size + 1, y0 + (rc[, 1] - 1) * size + 1,
                 size - 2, size - 2, color)
}

draw_preview <- function(type, x, y, color = piece_colors[type]) {
  shape <- pieces[[type]]
  shape <- shape[rowSums(shape) > 0, colSums(shape) > 0, drop = FALSE]
  size <- 20
  x0 <- x + (4 - ncol(shape)) * size / 2
  y0 <- y + (2 - nrow(shape)) * size / 2
  draw_cells(which(shape == 1, arr.ind = TRUE), color, x0, y0, size)
}

draw_label <- function(text, y, size = 20, color = "gray") {
  draw_text(text, 330, y, size, color)
}

draw_overlay <- function(title, subtitle) {
  draw_rectangle(0, 0, cols * scale, rows * scale, fade("black", 0.8))
  draw_text(title, (cols * scale - measure_text(title, 40)) / 2, 250, 40, "white")
  draw_text(subtitle, (cols * scale - measure_text(subtitle, 20)) / 2, 300, 20, "gray")
}

draw_game <- function() {
  begin_drawing()
  clear_background("black")

  # Playfield
  draw_rectangle(0, 0, cols * scale, rows * scale, "gray8")
  xs <- seq(0, cols * scale, scale)
  ys <- seq(0, rows * scale, scale)
  draw_line(xs, 0, xs, rows * scale, "gray15")
  draw_line(0, ys, cols * scale, ys, "gray15")

  filled <- which(game$board != 0, arr.ind = TRUE)
  draw_cells(filled, piece_colors[game$board[filled]])

  if (length(game$clearing) > 0) {
    draw_cells(cbind(rep(game$clearing, each = cols), seq_len(cols)), "white")
  }

  if (!is.null(game$piece)) {
    g <- cells(ghost())
    draw_rectangle_lines((g[, 2] - 1) * scale + 2, (g[, 1] - hidden - 1) * scale + 2,
                         scale - 4, scale - 4, piece_colors[game$piece$type])
    draw_cells(cells(game$piece), piece_colors[game$piece$type])
  }

  # Side panel
  draw_label("NEXT", 20)
  for (i in 1:3) draw_preview(game$queue[i], 340, 20 + i * 55)
  draw_label("HOLD", 260)
  if (!is.na(game$held)) draw_preview(game$held, 340, 300, if (game$can_hold) piece_colors[game$held] else "gray30")
  draw_label("SCORE", 380)
  draw_label(format(game$score, big.mark = ","), 405, 30, "white")
  draw_label("LEVEL", 455)
  draw_label(format(game$level), 480, 30, "white")
  draw_label("LINES", 530)
  draw_label(format(game$lines_cleared), 555, 30, "white")

  if (game$game_over) draw_overlay("GAME OVER", "Press Enter to restart")
  if (game$paused) draw_overlay("PAUSED", "Press P to continue")

  end_drawing()
}

# Game loop ----------------------------------------------------------------

init_window(window_size[1], window_size[2], "R & Raylib: Tetris")
set_target_fps(60)
new_game()

while (!window_should_close()) {
  dt <- get_frame_time()

  while ((k <- get_key_pressed()) != 0) {
    if (game$game_over) {
      if (k == key$enter) new_game()
    } else if (k == key$p) {
      game$paused <- !game$paused
    } else if (!game$paused && !is.null(game$piece)) {
      if (k == key$up || k == key$x) {
        if (try_rotate(1)) reset_lock()
      } else if (k == key$z) {
        if (try_rotate(-1)) reset_lock()
      } else if (k == key$space) {
        while (try_move(1, 0)) game$score <- game$score + 2
        lock_piece()
      } else if (k == key$c) {
        hold_piece()
      }
    }
  }

  if (!game$game_over && !game$paused && length(game$clearing) > 0) {
    game$clear_timer <- game$clear_timer - dt
    if (game$clear_timer <= 0) clear_lines()
  }

  if (!game$game_over && !game$paused && !is.null(game$piece)) {
    # Sideways movement with delayed auto shift
    dir <- is_key_down(key$right) - is_key_down(key$left)
    if (dir == 0) {
      game$das_dir <- 0
    } else if (dir != game$das_dir) {
      game$das_dir <- dir
      game$das_timer <- 0
      if (try_move(0, dir)) reset_lock()
    } else {
      game$das_timer <- game$das_timer + dt
      while (game$das_timer >= 0.17) {
        game$das_timer <- game$das_timer - 0.05
        if (try_move(0, dir)) reset_lock()
      }
    }

    # Gravity, twenty times faster while soft dropping. Progress is counted
    # in rows so that switching speed never releases a burst of rows.
    soft_drop <- is_key_down(key$down)
    game$fall_progress <- game$fall_progress + dt / (gravity() / if (soft_drop) 20 else 1)
    while (game$fall_progress >= 1) {
      game$fall_progress <- game$fall_progress - 1
      if (try_move(1, 0)) {
        if (soft_drop) game$score <- game$score + 1
      } else {
        game$fall_progress <- 0
      }
    }

    # Lock after resting on the stack for half a second
    if (fits(moved(game$piece, 1, 0))) {
      game$lock_timer <- 0
    } else {
      game$lock_timer <- game$lock_timer + dt
      if (game$lock_timer >= 0.5) lock_piece()
    }
  }

  draw_game()
}

close_window()
```
