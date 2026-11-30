# Do not edit by hand.

#' Rl Matrix Mode
#'
#'
#' @param mode An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # Switch to projection matrix, then back to modelview
#'   rl_matrix_mode(5889L)  # RL_PROJECTION
#'   rl_load_identity()
#'   rl_ortho(0.0, 400.0, 300.0, 0.0, -1.0, 1.0)
#'   rl_matrix_mode(5888L)  # RL_MODELVIEW
#'   rl_load_identity()
#' })
#'
#' @export
rl_matrix_mode <- function(mode) {
  if (!is_int(mode)) abort(paste0('`mode` must be an integer, not ', friendly_typeof(mode), '.'), call = NULL)
  rl_matrix_mode_(mode)
}

#' Rl Push Matrix
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_push_matrix()
#'   rl_translatef(200.0, 150.0, 0.0)
#'   rl_rotatef(30.0, 0.0, 0.0, 1.0)
#'   draw_rectangle(-60L, -25L, 120L, 50L, "skyblue")
#'   rl_pop_matrix()
#'   draw_rectangle(10L, 10L, 50L, 30L, "gold")
#' })
#'
#' @export
rl_push_matrix <- function() {
  rl_push_matrix_()
}

#' Rl Pop Matrix
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_push_matrix()
#'   rl_translatef(200.0, 150.0, 0.0)
#'   rl_rotatef(30.0, 0.0, 0.0, 1.0)
#'   draw_rectangle(-60L, -25L, 120L, 50L, "skyblue")
#'   rl_pop_matrix()
#'   draw_rectangle(10L, 10L, 50L, 30L, "gold")
#' })
#'
#' @export
rl_pop_matrix <- function() {
  rl_pop_matrix_()
}

#' Rl Load Identity
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_push_matrix()
#'   rl_translatef(200.0, 150.0, 0.0)
#'   rl_load_identity()  # reset to identity, translation cancelled
#'   draw_rectangle(80L, 60L, 120L, 80L, "coral")
#'   rl_pop_matrix()
#' })
#'
#' @export
rl_load_identity <- function() {
  rl_load_identity_()
}

#' Rl Translatef
#'
#'
#' @param x A number.
#' @param y A number.
#' @param z A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_push_matrix()
#'   rl_translatef(130.0, 100.0, 0.0)
#'   draw_rectangle(-40L, -25L, 80L, 50L, "violet")
#'   rl_pop_matrix()
#' })
#'
#' @export
rl_translatef <- function(x, y, z) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  rl_translatef_(x, y, z)
}

#' Rl Rotatef
#'
#'
#' @param angle A number.
#' @param x A number.
#' @param y A number.
#' @param z A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_push_matrix()
#'   rl_translatef(200.0, 150.0, 0.0)
#'   rl_rotatef(45.0, 0.0, 0.0, 1.0)
#'   draw_rectangle(-60L, -20L, 120L, 40L, "limegreen")
#'   rl_pop_matrix()
#' })
#'
#' @export
rl_rotatef <- function(angle, x, y, z) {
  if (!is_float(angle)) abort(paste0('`angle` must be a number, not ', friendly_typeof(angle), '.'), call = NULL)
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  rl_rotatef_(angle, x, y, z)
}

#' Rl Scalef
#'
#'
#' @param x A number.
#' @param y A number.
#' @param z A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_push_matrix()
#'   rl_scalef(1.5, 1.5, 1.0)
#'   draw_circle(130L, 100L, 50.0, "orange")
#'   rl_pop_matrix()
#' })
#'
#' @export
rl_scalef <- function(x, y, z) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  rl_scalef_(x, y, z)
}

#' Rl Frustum
#'
#'
#' @param left A number.
#' @param right A number.
#' @param bottom A number.
#' @param top A number.
#' @param znear A number.
#' @param zfar A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_matrix_mode(5889L)  # RL_PROJECTION
#'   rl_load_identity()
#'   rl_frustum(-1.0, 1.0, -0.75, 0.75, 0.1, 100.0)
#'   rl_matrix_mode(5888L)  # RL_MODELVIEW
#'   rl_load_identity()
#' })
#'
#' @export
rl_frustum <- function(left, right, bottom, top, znear, zfar) {
  if (!is_float(left)) abort(paste0('`left` must be a number, not ', friendly_typeof(left), '.'), call = NULL)
  if (!is_float(right)) abort(paste0('`right` must be a number, not ', friendly_typeof(right), '.'), call = NULL)
  if (!is_float(bottom)) abort(paste0('`bottom` must be a number, not ', friendly_typeof(bottom), '.'), call = NULL)
  if (!is_float(top)) abort(paste0('`top` must be a number, not ', friendly_typeof(top), '.'), call = NULL)
  if (!is_float(znear)) abort(paste0('`znear` must be a number, not ', friendly_typeof(znear), '.'), call = NULL)
  if (!is_float(zfar)) abort(paste0('`zfar` must be a number, not ', friendly_typeof(zfar), '.'), call = NULL)
  rl_frustum_(left, right, bottom, top, znear, zfar)
}

#' Rl Ortho
#'
#'
#' @param left A number.
#' @param right A number.
#' @param bottom A number.
#' @param top A number.
#' @param znear A number.
#' @param zfar A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_matrix_mode(5889L)  # RL_PROJECTION
#'   rl_load_identity()
#'   rl_ortho(0.0, 800.0, 600.0, 0.0, -1.0, 1.0)
#'   rl_matrix_mode(5888L)  # RL_MODELVIEW
#'   rl_load_identity()
#' })
#'
#' @export
rl_ortho <- function(left, right, bottom, top, znear, zfar) {
  if (!is_float(left)) abort(paste0('`left` must be a number, not ', friendly_typeof(left), '.'), call = NULL)
  if (!is_float(right)) abort(paste0('`right` must be a number, not ', friendly_typeof(right), '.'), call = NULL)
  if (!is_float(bottom)) abort(paste0('`bottom` must be a number, not ', friendly_typeof(bottom), '.'), call = NULL)
  if (!is_float(top)) abort(paste0('`top` must be a number, not ', friendly_typeof(top), '.'), call = NULL)
  if (!is_float(znear)) abort(paste0('`znear` must be a number, not ', friendly_typeof(znear), '.'), call = NULL)
  if (!is_float(zfar)) abort(paste0('`zfar` must be a number, not ', friendly_typeof(zfar), '.'), call = NULL)
  rl_ortho_(left, right, bottom, top, znear, zfar)
}

#' Rl Viewport
#'
#'
#' @param x An integer.
#' @param y An integer.
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkblue")
#'   rl_viewport(50L, 50L, 300L, 200L)
#'   draw_circle(150L, 100L, 60.0, "gold")
#'   rl_viewport(0L, 0L, 400L, 300L)
#' })
#'
#' @export
rl_viewport <- function(x, y, width, height) {
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  rl_viewport_(x, y, width, height)
}

#' Rl Set Clip Planes
#'
#'
#' @param near_plane A number.
#' @param far_plane A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_set_clip_planes(0.01, 1000.0)
#'   c(rl_get_cull_distance_near(), rl_get_cull_distance_far())
#' })
#'
#' @export
rl_set_clip_planes <- function(near_plane, far_plane) {
  if (!is_float(near_plane)) abort(paste0('`near_plane` must be a number, not ', friendly_typeof(near_plane), '.'), call = NULL)
  if (!is_float(far_plane)) abort(paste0('`far_plane` must be a number, not ', friendly_typeof(far_plane), '.'), call = NULL)
  rl_set_clip_planes_(near_plane, far_plane)
}

#' Rl Get Cull Distance Near
#'
#'
#' @return A single number: the near cull plane distance.
#'
#' @examples
#' rl_get_cull_distance_near()
#'
#' @export
rl_get_cull_distance_near <- function() {
  rl_get_cull_distance_near_()
}

#' Rl Get Cull Distance Far
#'
#'
#' @return A single number: the far cull plane distance.
#'
#' @examples
#' rl_get_cull_distance_far()
#'
#' @export
rl_get_cull_distance_far <- function() {
  rl_get_cull_distance_far_()
}

#' Rl Begin
#'
#'
#' @param mode An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color4ub(255L, 100L, 50L, 255L)
#'   rl_vertex2f(200.0, 50.0)
#'   rl_vertex2f(100.0, 200.0)
#'   rl_vertex2f(300.0, 200.0)
#'   rl_end()
#' })
#'
#' @export
rl_begin <- function(mode) {
  if (!is_int(mode)) abort(paste0('`mode` must be an integer, not ', friendly_typeof(mode), '.'), call = NULL)
  rl_begin_(mode)
}

#' Rl End
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color4ub(255L, 100L, 50L, 255L)
#'   rl_vertex2f(200.0, 50.0)
#'   rl_vertex2f(100.0, 200.0)
#'   rl_vertex2f(300.0, 200.0)
#'   rl_end()
#' })
#'
#' @export
rl_end <- function() {
  rl_end_()
}

#' Rl Vertex2i
#'
#'
#' @param x An integer.
#' @param y An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color4ub(50L, 150L, 255L, 255L)
#'   rl_vertex2i(200L, 50L)
#'   rl_vertex2i(100L, 200L)
#'   rl_vertex2i(300L, 200L)
#'   rl_end()
#' })
#'
#' @export
rl_vertex2i <- function(x, y) {
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  rl_vertex2i_(x, y)
}

#' Rl Vertex2f
#'
#'
#' @param x A number.
#' @param y A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(7L)  # RL_QUADS
#'   rl_color4ub(100L, 200L, 100L, 255L)
#'   rl_vertex2f(100.0, 80.0)
#'   rl_vertex2f(300.0, 80.0)
#'   rl_vertex2f(300.0, 220.0)
#'   rl_vertex2f(100.0, 220.0)
#'   rl_end()
#' })
#'
#' @export
rl_vertex2f <- function(x, y) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  rl_vertex2f_(x, y)
}

#' Rl Vertex3f
#'
#'
#' @param x A number.
#' @param y A number.
#' @param z A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color4ub(255L, 165L, 0L, 255L)
#'   rl_vertex3f(-1.0, -1.0, 0.0)
#'   rl_vertex3f( 1.0, -1.0, 0.0)
#'   rl_vertex3f( 0.0,  1.0, 0.0)
#'   rl_end()
#' })
#'
#' @export
rl_vertex3f <- function(x, y, z) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  rl_vertex3f_(x, y, z)
}

#' Rl Tex Coord2f
#'
#'
#' @param x A number.
#' @param y A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "red", "white")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   raylibr_screenshot(function() {
#'     clear_background("darkgray")
#'     rl_enable_texture(tex$id)
#'     rl_begin(7L)  # RL_QUADS
#'     rl_color4ub(255L, 255L, 255L, 255L)
#'     rl_tex_coord2f(0.0, 0.0); rl_vertex2f(100.0, 80.0)
#'     rl_tex_coord2f(1.0, 0.0); rl_vertex2f(300.0, 80.0)
#'     rl_tex_coord2f(1.0, 1.0); rl_vertex2f(300.0, 220.0)
#'     rl_tex_coord2f(0.0, 1.0); rl_vertex2f(100.0, 220.0)
#'     rl_end()
#'     rl_disable_texture()
#'   })
#'   unload_texture(tex)
#' })
#'
#' @export
rl_tex_coord2f <- function(x, y) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  rl_tex_coord2f_(x, y)
}

#' Rl Normal3f
#'
#'
#' @param x A number.
#' @param y A number.
#' @param z A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_normal3f(0.0, 0.0, 1.0)
#'   rl_color4ub(200L, 100L, 50L, 255L)
#'   rl_vertex3f(-1.0, -1.0, 0.0)
#'   rl_vertex3f( 1.0, -1.0, 0.0)
#'   rl_vertex3f( 0.0,  1.0, 0.0)
#'   rl_end()
#' })
#'
#' @export
rl_normal3f <- function(x, y, z) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  rl_normal3f_(x, y, z)
}

#' Rl Color4ub
#'
#'
#' @param r A non-negative integer (0-255).
#' @param g A non-negative integer (0-255).
#' @param b A non-negative integer (0-255).
#' @param a A non-negative integer (0-255).
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color4ub(255L, 100L, 50L, 255L)
#'   rl_vertex2f(200.0, 50.0)
#'   rl_vertex2f(100.0, 200.0)
#'   rl_vertex2f(300.0, 200.0)
#'   rl_end()
#' })
#'
#' @export
rl_color4ub <- function(r, g, b, a) {
  if (!is_unsigned_char(r)) abort(paste0('`r` must be a non-negative integer (0-255), not ', friendly_typeof(r), '.'), call = NULL)
  if (!is_unsigned_char(g)) abort(paste0('`g` must be a non-negative integer (0-255), not ', friendly_typeof(g), '.'), call = NULL)
  if (!is_unsigned_char(b)) abort(paste0('`b` must be a non-negative integer (0-255), not ', friendly_typeof(b), '.'), call = NULL)
  if (!is_unsigned_char(a)) abort(paste0('`a` must be a non-negative integer (0-255), not ', friendly_typeof(a), '.'), call = NULL)
  rl_color4ub_(r, g, b, a)
}

#' Rl Color3f
#'
#'
#' @param x A number.
#' @param y A number.
#' @param z A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color3f(0.2, 0.8, 0.5)
#'   rl_vertex2f(200.0, 50.0)
#'   rl_vertex2f(100.0, 220.0)
#'   rl_vertex2f(300.0, 220.0)
#'   rl_end()
#' })
#'
#' @export
rl_color3f <- function(x, y, z) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  rl_color3f_(x, y, z)
}

#' Rl Color4f
#'
#'
#' @param x A number.
#' @param y A number.
#' @param z A number.
#' @param w A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_begin(4L)  # RL_TRIANGLES
#'   rl_color4f(1.0, 0.5, 0.0, 0.8)
#'   rl_vertex2f(200.0, 50.0)
#'   rl_vertex2f(100.0, 220.0)
#'   rl_vertex2f(300.0, 220.0)
#'   rl_end()
#' })
#'
#' @export
rl_color4f <- function(x, y, z, w) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(z)) abort(paste0('`z` must be a number, not ', friendly_typeof(z), '.'), call = NULL)
  if (!is_float(w)) abort(paste0('`w` must be a number, not ', friendly_typeof(w), '.'), call = NULL)
  rl_color4f_(x, y, z, w)
}

#' Rl Enable Vertex Array
#'
#'
#' @param vao_id A non-negative integer.
#'
#' @return `TRUE` if the vertex array object (VAO) with ID `vao_id` was successfully bound, otherwise `FALSE`.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   bound <- rl_enable_vertex_array(vao)
#'   rl_disable_vertex_array()
#'   rl_unload_vertex_array(vao)
#'   bound
#' })
#'
#' @export
rl_enable_vertex_array <- function(vao_id) {
  if (!is_unsigned_int(vao_id)) abort(paste0('`vao_id` must be a non-negative integer, not ', friendly_typeof(vao_id), '.'), call = NULL)
  rl_enable_vertex_array_(vao_id)
}

#' Rl Disable Vertex Array
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   bound <- rl_enable_vertex_array(vao)
#'   rl_disable_vertex_array()
#'   rl_unload_vertex_array(vao)
#'   bound
#' })
#'
#' @export
rl_disable_vertex_array <- function() {
  rl_disable_vertex_array_()
}

#' Rl Enable Vertex Buffer
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # VBOs are typically managed by raylib internally;
#'   # here we show the bind/unbind pattern with buffer ID 0 (no-op).
#'   rl_enable_vertex_buffer(0L)
#'   rl_disable_vertex_buffer()
#' })
#'
#' @export
rl_enable_vertex_buffer <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_enable_vertex_buffer_(id)
}

#' Rl Disable Vertex Buffer
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # VBOs are typically managed by raylib internally;
#'   # here we show the bind/unbind pattern with buffer ID 0 (no-op).
#'   rl_enable_vertex_buffer(0L)
#'   rl_disable_vertex_buffer()
#' })
#'
#' @export
rl_disable_vertex_buffer <- function() {
  rl_disable_vertex_buffer_()
}

#' Rl Enable Vertex Buffer Element
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_vertex_buffer_element(0L)
#'   rl_disable_vertex_buffer_element()
#' })
#'
#' @export
rl_enable_vertex_buffer_element <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_enable_vertex_buffer_element_(id)
}

#' Rl Disable Vertex Buffer Element
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_vertex_buffer_element(0L)
#'   rl_disable_vertex_buffer_element()
#' })
#'
#' @export
rl_disable_vertex_buffer_element <- function() {
  rl_disable_vertex_buffer_element_()
}

#' Rl Enable Vertex Attribute
#'
#'
#' @param index A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_vertex_attribute(0L)   # position attribute
#'   rl_disable_vertex_attribute(0L)
#' })
#'
#' @export
rl_enable_vertex_attribute <- function(index) {
  if (!is_unsigned_int(index)) abort(paste0('`index` must be a non-negative integer, not ', friendly_typeof(index), '.'), call = NULL)
  rl_enable_vertex_attribute_(index)
}

#' Rl Disable Vertex Attribute
#'
#'
#' @param index A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_vertex_attribute(0L)   # position attribute
#'   rl_disable_vertex_attribute(0L)
#' })
#'
#' @export
rl_disable_vertex_attribute <- function(index) {
  if (!is_unsigned_int(index)) abort(paste0('`index` must be a non-negative integer, not ', friendly_typeof(index), '.'), call = NULL)
  rl_disable_vertex_attribute_(index)
}

#' Rl Disable State Pointer
#'
#'
#' @param vertex_attrib_type An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # Disables a fixed-function vertex array pointer (legacy OpenGL 1.x).
#'   # In OpenGL 3.3+ core profile this is a no-op.
#'   rl_disable_state_pointer(0L)
#' })
#'
#' @export
rl_disable_state_pointer <- function(vertex_attrib_type) {
  if (!is_int(vertex_attrib_type)) abort(paste0('`vertex_attrib_type` must be an integer, not ', friendly_typeof(vertex_attrib_type), '.'), call = NULL)
  rl_disable_state_pointer_(vertex_attrib_type)
}

#' Rl Active Texture Slot
#'
#'
#' @param slot An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   texture <- load_texture_from_image(gen_image_checked(64L, 64L, 8L, 8L, "red", "white"))
#'   # Bind the texture to texture unit 1, e.g. for a shader with two samplers
#'   rl_active_texture_slot(1L)
#'   rl_enable_texture(texture$id)
#'   # Unbind it and make unit 0, raylib's default, active again
#'   rl_disable_texture()
#'   rl_active_texture_slot(0L)
#'   unload_texture(texture)
#' })
#'
#' @export
rl_active_texture_slot <- function(slot) {
  if (!is_int(slot)) abort(paste0('`slot` must be an integer, not ', friendly_typeof(slot), '.'), call = NULL)
  rl_active_texture_slot_(slot)
}

#' Rl Enable Texture
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(32L, 32L, "blue")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   rl_enable_texture(tex$id)
#'   rl_disable_texture()
#'   unload_texture(tex)
#' })
#'
#' @export
rl_enable_texture <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_enable_texture_(id)
}

#' Rl Disable Texture
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(32L, 32L, "blue")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   rl_enable_texture(tex$id)
#'   rl_disable_texture()
#'   unload_texture(tex)
#' })
#'
#' @export
rl_disable_texture <- function() {
  rl_disable_texture_()
}

#' Rl Enable Texture Cubemap
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   id <- rl_get_texture_id_default()
#'   rl_enable_texture_cubemap(id)
#'   rl_disable_texture_cubemap()
#' })
#'
#' @export
rl_enable_texture_cubemap <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_enable_texture_cubemap_(id)
}

#' Rl Disable Texture Cubemap
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   id <- rl_get_texture_id_default()
#'   rl_enable_texture_cubemap(id)
#'   rl_disable_texture_cubemap()
#' })
#'
#' @export
rl_disable_texture_cubemap <- function() {
  rl_disable_texture_cubemap_()
}

#' Rl Texture Parameters
#'
#'
#' @param id A non-negative integer.
#' @param param An integer.
#' @param value An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(32L, 32L, "green")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   rl_texture_parameters(tex$id, 0x2800L, 0x2601L)  # GL_TEXTURE_MAG_FILTER = LINEAR
#'   rl_texture_parameters(tex$id, 0x2801L, 0x2601L)  # GL_TEXTURE_MIN_FILTER = LINEAR
#'   unload_texture(tex)
#' })
#'
#' @export
rl_texture_parameters <- function(id, param, value) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_int(param)) abort(paste0('`param` must be an integer, not ', friendly_typeof(param), '.'), call = NULL)
  if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
  rl_texture_parameters_(id, param, value)
}

#' Rl Cubemap Parameters
#'
#'
#' @param id A non-negative integer.
#' @param param An integer.
#' @param value An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   id <- rl_get_texture_id_default()
#'   rl_cubemap_parameters(id, 0x2800L, 0x2601L)  # GL_TEXTURE_MAG_FILTER = LINEAR
#' })
#'
#' @export
rl_cubemap_parameters <- function(id, param, value) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_int(param)) abort(paste0('`param` must be an integer, not ', friendly_typeof(param), '.'), call = NULL)
  if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
  rl_cubemap_parameters_(id, param, value)
}

#' Rl Enable Shader
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(0.5, 0.5, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   rl_enable_shader(prog_id)
#'   rl_disable_shader()
#'   rl_unload_shader_program(prog_id)
#' })
#'
#' @export
rl_enable_shader <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_enable_shader_(id)
}

#' Rl Disable Shader
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(0.5, 0.5, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   rl_enable_shader(prog_id)
#'   rl_disable_shader()
#'   rl_unload_shader_program(prog_id)
#' })
#'
#' @export
rl_disable_shader <- function() {
  rl_disable_shader_()
}

#' Rl Enable Framebuffer
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   rl_enable_framebuffer(fbo)
#'   rl_disable_framebuffer()
#'   rl_unload_framebuffer(fbo)
#' })
#'
#' @export
rl_enable_framebuffer <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_enable_framebuffer_(id)
}

#' Rl Disable Framebuffer
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   rl_enable_framebuffer(fbo)
#'   rl_disable_framebuffer()
#'   rl_unload_framebuffer(fbo)
#' })
#'
#' @export
rl_disable_framebuffer <- function() {
  rl_disable_framebuffer_()
}

#' Rl Get Active Framebuffer
#'
#'
#' @return A single integer: the OpenGL ID of the currently active framebuffer object, or 0 if the default framebuffer is active.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_active_framebuffer()  # 0 = default framebuffer
#' })
#'
#' @export
rl_get_active_framebuffer <- function() {
  rl_get_active_framebuffer_()
}

#' Rl Active Draw Buffers
#'
#'
#' @param count An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_active_draw_buffers(1L)  # 1 draw buffer active (default)
#' })
#'
#' @export
rl_active_draw_buffers <- function(count) {
  if (!is_int(count)) abort(paste0('`count` must be an integer, not ', friendly_typeof(count), '.'), call = NULL)
  rl_active_draw_buffers_(count)
}

#' Rl Blit Framebuffer
#'
#'
#' @param src_x An integer.
#' @param src_y An integer.
#' @param src_width An integer.
#' @param src_height An integer.
#' @param dst_x An integer.
#' @param dst_y An integer.
#' @param dst_width An integer.
#' @param dst_height An integer.
#' @param buffer_mask An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # Blit from default framebuffer (0) to itself - a no-op demonstration
#'   rl_bind_framebuffer(36008L, 0L)  # GL_READ_FRAMEBUFFER = 36008
#'   rl_bind_framebuffer(36009L, 0L)  # GL_DRAW_FRAMEBUFFER = 36009
#'   rl_blit_framebuffer(0L, 0L, 128L, 128L, 0L, 0L, 128L, 128L, 16384L)  # GL_COLOR_BUFFER_BIT
#'   rl_bind_framebuffer(36160L, 0L)  # GL_FRAMEBUFFER - restore
#' })
#'
#' @export
rl_blit_framebuffer <- function(src_x, src_y, src_width, src_height, dst_x, dst_y, dst_width, dst_height, buffer_mask) {
  if (!is_int(src_x)) abort(paste0('`src_x` must be an integer, not ', friendly_typeof(src_x), '.'), call = NULL)
  if (!is_int(src_y)) abort(paste0('`src_y` must be an integer, not ', friendly_typeof(src_y), '.'), call = NULL)
  if (!is_int(src_width)) abort(paste0('`src_width` must be an integer, not ', friendly_typeof(src_width), '.'), call = NULL)
  if (!is_int(src_height)) abort(paste0('`src_height` must be an integer, not ', friendly_typeof(src_height), '.'), call = NULL)
  if (!is_int(dst_x)) abort(paste0('`dst_x` must be an integer, not ', friendly_typeof(dst_x), '.'), call = NULL)
  if (!is_int(dst_y)) abort(paste0('`dst_y` must be an integer, not ', friendly_typeof(dst_y), '.'), call = NULL)
  if (!is_int(dst_width)) abort(paste0('`dst_width` must be an integer, not ', friendly_typeof(dst_width), '.'), call = NULL)
  if (!is_int(dst_height)) abort(paste0('`dst_height` must be an integer, not ', friendly_typeof(dst_height), '.'), call = NULL)
  if (!is_int(buffer_mask)) abort(paste0('`buffer_mask` must be an integer, not ', friendly_typeof(buffer_mask), '.'), call = NULL)
  rl_blit_framebuffer_(src_x, src_y, src_width, src_height, dst_x, dst_y, dst_width, dst_height, buffer_mask)
}

#' Rl Bind Framebuffer
#'
#'
#' @param target A non-negative integer.
#' @param framebuffer A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   rl_bind_framebuffer(36160L, fbo)  # GL_FRAMEBUFFER = 36160
#'   rl_bind_framebuffer(36160L, 0L)   # restore default framebuffer
#'   rl_unload_framebuffer(fbo)
#' })
#'
#' @export
rl_bind_framebuffer <- function(target, framebuffer) {
  if (!is_unsigned_int(target)) abort(paste0('`target` must be a non-negative integer, not ', friendly_typeof(target), '.'), call = NULL)
  if (!is_unsigned_int(framebuffer)) abort(paste0('`framebuffer` must be a non-negative integer, not ', friendly_typeof(framebuffer), '.'), call = NULL)
  rl_bind_framebuffer_(target, framebuffer)
}

#' Rl Enable Color Blend
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_color_blend()
#'   draw_circle(180L, 150L, 60.0, color_alpha("red", 0.6))
#'   draw_circle(220L, 150L, 60.0, color_alpha("blue", 0.6))
#'   rl_disable_color_blend()
#' })
#'
#' @export
rl_enable_color_blend <- function() {
  rl_enable_color_blend_()
}

#' Rl Disable Color Blend
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_color_blend()
#'   draw_circle(180L, 150L, 60.0, color_alpha("red", 0.6))
#'   draw_circle(220L, 150L, 60.0, color_alpha("blue", 0.6))
#'   rl_disable_color_blend()
#' })
#'
#' @export
rl_disable_color_blend <- function() {
  rl_disable_color_blend_()
}

#' Rl Enable Depth Test
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_depth_test()
#'   draw_cube(c(0, 0, 0), 1.5, 1.5, 1.5, "red")
#'   draw_cube(c(0.5, 0.5, 0.5), 1.5, 1.5, 1.5, "blue")
#'   rl_disable_depth_test()
#' })
#'
#' @export
rl_enable_depth_test <- function() {
  rl_enable_depth_test_()
}

#' Rl Disable Depth Test
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_depth_test()
#'   draw_cube(c(0, 0, 0), 1.5, 1.5, 1.5, "red")
#'   draw_cube(c(0.5, 0.5, 0.5), 1.5, 1.5, 1.5, "blue")
#'   rl_disable_depth_test()
#' })
#'
#' @export
rl_disable_depth_test <- function() {
  rl_disable_depth_test_()
}

#' Rl Enable Depth Mask
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_depth_mask()
#'   rl_disable_depth_mask()
#' })
#'
#' @export
rl_enable_depth_mask <- function() {
  rl_enable_depth_mask_()
}

#' Rl Disable Depth Mask
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_depth_mask()
#'   rl_disable_depth_mask()
#' })
#'
#' @export
rl_disable_depth_mask <- function() {
  rl_disable_depth_mask_()
}

#' Rl Enable Backface Culling
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_backface_culling()
#'   draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "orange")
#'   rl_disable_backface_culling()
#' })
#'
#' @export
rl_enable_backface_culling <- function() {
  rl_enable_backface_culling_()
}

#' Rl Disable Backface Culling
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_backface_culling()
#'   draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "orange")
#'   rl_disable_backface_culling()
#' })
#'
#' @export
rl_disable_backface_culling <- function() {
  rl_disable_backface_culling_()
}

#' Rl Color Mask
#'
#'
#' @param r A logical.
#' @param g A logical.
#' @param b A logical.
#' @param a A logical.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("white")
#'   rl_color_mask(TRUE, FALSE, FALSE, TRUE)  # draw only red channel
#'   draw_circle(200L, 150L, 80.0, "blue")   # only red component (0) written
#'   rl_color_mask(TRUE, TRUE, TRUE, TRUE)   # restore
#' })
#'
#' @export
rl_color_mask <- function(r, g, b, a) {
  if (!is_bool(r)) abort(paste0('`r` must be a logical, not ', friendly_typeof(r), '.'), call = NULL)
  if (!is_bool(g)) abort(paste0('`g` must be a logical, not ', friendly_typeof(g), '.'), call = NULL)
  if (!is_bool(b)) abort(paste0('`b` must be a logical, not ', friendly_typeof(b), '.'), call = NULL)
  if (!is_bool(a)) abort(paste0('`a` must be a logical, not ', friendly_typeof(a), '.'), call = NULL)
  rl_color_mask_(r, g, b, a)
}

#' Rl Set Cull Face
#'
#'
#' @param mode An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_backface_culling()
#'   rl_set_cull_face(1L)  # RL_CULL_FACE_BACK
#'   draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "skyblue")
#'   rl_disable_backface_culling()
#'   rl_set_cull_face(1L)  # restore to default back-face culling
#' })
#'
#' @export
rl_set_cull_face <- function(mode) {
  if (!is_int(mode)) abort(paste0('`mode` must be an integer, not ', friendly_typeof(mode), '.'), call = NULL)
  rl_set_cull_face_(mode)
}

#' Rl Enable Scissor Test
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_scissor_test()
#'   rl_scissor(80L, 80L, 240L, 140L)
#'   draw_rectangle(0L, 0L, 400L, 300L, "gold")
#'   rl_disable_scissor_test()
#' })
#'
#' @export
rl_enable_scissor_test <- function() {
  rl_enable_scissor_test_()
}

#' Rl Disable Scissor Test
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_scissor_test()
#'   rl_scissor(80L, 80L, 240L, 140L)
#'   draw_rectangle(0L, 0L, 400L, 300L, "gold")
#'   rl_disable_scissor_test()
#' })
#'
#' @export
rl_disable_scissor_test <- function() {
  rl_disable_scissor_test_()
}

#' Rl Scissor
#'
#'
#' @param x An integer.
#' @param y An integer.
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_scissor_test()
#'   rl_scissor(80L, 80L, 240L, 140L)
#'   draw_rectangle(0L, 0L, 400L, 300L, "gold")
#'   rl_disable_scissor_test()
#' })
#'
#' @export
rl_scissor <- function(x, y, width, height) {
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  rl_scissor_(x, y, width, height)
}

#' Rl Enable Point Mode
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_point_mode()
#'   draw_circle(200L, 150L, 50.0, "limegreen")
#'   rl_disable_point_mode()
#'   draw_circle(100L, 100L, 20.0, "gold")
#' })
#'
#' @export
rl_enable_point_mode <- function() {
  rl_enable_point_mode_()
}

#' Rl Disable Point Mode
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_point_mode()
#'   draw_circle(200L, 150L, 50.0, "limegreen")
#'   rl_disable_point_mode()
#'   draw_circle(100L, 100L, 20.0, "gold")
#' })
#'
#' @export
rl_disable_point_mode <- function() {
  rl_disable_point_mode_()
}

#' Rl Set Point Size
#'
#'
#' @param size A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_point_mode()
#'   old_sz <- rl_get_point_size()
#'   rl_set_point_size(8.0)
#'   rl_begin(4L)  # RL_TRIANGLES (points drawn at each vertex)
#'   rl_color4ub(255L, 220L, 50L, 255L)
#'   rl_vertex2f(200.0, 80.0)
#'   rl_vertex2f(100.0, 220.0)
#'   rl_vertex2f(300.0, 220.0)
#'   rl_end()
#'   rl_set_point_size(old_sz)
#'   rl_disable_point_mode()
#' })
#'
#' @export
rl_set_point_size <- function(size) {
  if (!is_float(size)) abort(paste0('`size` must be a number, not ', friendly_typeof(size), '.'), call = NULL)
  rl_set_point_size_(size)
}

#' Rl Get Point Size
#'
#'
#' @return A single number: the current point drawing size in pixels.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_point_size()
#' })
#'
#' @export
rl_get_point_size <- function() {
  rl_get_point_size_()
}

#' Rl Enable Wire Mode
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_wire_mode()
#'   draw_sphere(c(0, 0, 0), 1.0, "limegreen")
#'   rl_disable_wire_mode()
#' })
#'
#' @export
rl_enable_wire_mode <- function() {
  rl_enable_wire_mode_()
}

#' Rl Disable Wire Mode
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_enable_wire_mode()
#'   draw_sphere(c(0, 0, 0), 1.0, "limegreen")
#'   rl_disable_wire_mode()
#' })
#'
#' @export
rl_disable_wire_mode <- function() {
  rl_disable_wire_mode_()
}

#' Rl Set Line Width
#'
#'
#' @param width A number.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   old_w <- rl_get_line_width()
#'   rl_set_line_width(3.0)
#'   rl_begin(1L)  # RL_LINES
#'   rl_color4ub(255L, 255L, 0L, 255L)
#'   rl_vertex2f(50.0, 150.0)
#'   rl_vertex2f(350.0, 150.0)
#'   rl_end()
#'   rl_set_line_width(old_w)
#' })
#'
#' @export
rl_set_line_width <- function(width) {
  if (!is_float(width)) abort(paste0('`width` must be a number, not ', friendly_typeof(width), '.'), call = NULL)
  rl_set_line_width_(width)
}

#' Rl Get Line Width
#'
#'
#' @return A single number: the current line drawing width in pixels.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_line_width()
#' })
#'
#' @export
rl_get_line_width <- function() {
  rl_get_line_width_()
}

#' Rl Enable Smooth Lines
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_smooth_lines()
#'   rl_begin(1L)  # RL_LINES
#'   rl_color4ub(255L, 255L, 100L, 255L)
#'   rl_vertex2f(50.0, 150.0)
#'   rl_vertex2f(350.0, 150.0)
#'   rl_end()
#'   rl_disable_smooth_lines()
#' })
#'
#' @export
rl_enable_smooth_lines <- function() {
  rl_enable_smooth_lines_()
}

#' Rl Disable Smooth Lines
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_enable_smooth_lines()
#'   rl_begin(1L)  # RL_LINES
#'   rl_color4ub(255L, 255L, 100L, 255L)
#'   rl_vertex2f(50.0, 150.0)
#'   rl_vertex2f(350.0, 150.0)
#'   rl_end()
#'   rl_disable_smooth_lines()
#' })
#'
#' @export
rl_disable_smooth_lines <- function() {
  rl_disable_smooth_lines_()
}

#' Rl Enable Stereo Render
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   enabled <- rl_is_stereo_render_enabled()
#'   rl_disable_stereo_render()
#'   enabled
#' })
#'
#' @export
rl_enable_stereo_render <- function() {
  rl_enable_stereo_render_()
}

#' Rl Disable Stereo Render
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   enabled <- rl_is_stereo_render_enabled()
#'   rl_disable_stereo_render()
#'   enabled
#' })
#'
#' @export
rl_disable_stereo_render <- function() {
  rl_disable_stereo_render_()
}

#' Rl Is Stereo Render Enabled
#'
#'
#' @return `TRUE` if stereo rendering is currently enabled, otherwise `FALSE`.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   enabled <- rl_is_stereo_render_enabled()
#'   rl_disable_stereo_render()
#'   enabled
#' })
#'
#' @export
rl_is_stereo_render_enabled <- function() {
  rl_is_stereo_render_enabled_()
}

#' Rl Clear Color
#'
#'
#' @param r A non-negative integer (0-255).
#' @param g A non-negative integer (0-255).
#' @param b A non-negative integer (0-255).
#' @param a A non-negative integer (0-255).
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   rl_clear_color(30L, 60L, 90L, 255L)
#'   rl_clear_screen_buffers()
#'   draw_circle(200L, 150L, 60.0, "gold")
#' })
#'
#' @export
rl_clear_color <- function(r, g, b, a) {
  if (!is_unsigned_char(r)) abort(paste0('`r` must be a non-negative integer (0-255), not ', friendly_typeof(r), '.'), call = NULL)
  if (!is_unsigned_char(g)) abort(paste0('`g` must be a non-negative integer (0-255), not ', friendly_typeof(g), '.'), call = NULL)
  if (!is_unsigned_char(b)) abort(paste0('`b` must be a non-negative integer (0-255), not ', friendly_typeof(b), '.'), call = NULL)
  if (!is_unsigned_char(a)) abort(paste0('`a` must be a non-negative integer (0-255), not ', friendly_typeof(a), '.'), call = NULL)
  rl_clear_color_(r, g, b, a)
}

#' Rl Clear Screen Buffers
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   rl_clear_color(30L, 60L, 90L, 255L)
#'   rl_clear_screen_buffers()
#'   draw_circle(200L, 150L, 60.0, "gold")
#' })
#'
#' @export
rl_clear_screen_buffers <- function() {
  rl_clear_screen_buffers_()
}

#' Rl Check Errors
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_check_errors()  # logs any pending GL errors; none expected here
#' })
#'
#' @export
rl_check_errors <- function() {
  rl_check_errors_()
}

#' Rl Set Blend Mode
#'
#'
#' @param mode An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_set_blend_mode(1L)  # RL_BLEND_ADDITIVE
#'   draw_circle(180L, 150L, 60.0, "red")
#'   draw_circle(220L, 150L, 60.0, "blue")
#'   rl_set_blend_mode(0L)  # RL_BLEND_ALPHA (restore)
#' })
#'
#' @export
rl_set_blend_mode <- function(mode) {
  if (!is_int(mode)) abort(paste0('`mode` must be an integer, not ', friendly_typeof(mode), '.'), call = NULL)
  rl_set_blend_mode_(mode)
}

#' Rl Set Blend Factors
#'
#'
#' @param gl_src_factor An integer.
#' @param gl_dst_factor An integer.
#' @param gl_equation An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_set_blend_mode(6L)  # RL_BLEND_CUSTOM
#'   rl_set_blend_factors(770L, 771L, 32774L)  # GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA, GL_FUNC_ADD
#'   draw_circle(180L, 150L, 60.0, color_alpha("red", 0.7))
#'   draw_circle(220L, 150L, 60.0, color_alpha("blue", 0.7))
#'   rl_set_blend_mode(0L)  # restore
#' })
#'
#' @export
rl_set_blend_factors <- function(gl_src_factor, gl_dst_factor, gl_equation) {
  if (!is_int(gl_src_factor)) abort(paste0('`gl_src_factor` must be an integer, not ', friendly_typeof(gl_src_factor), '.'), call = NULL)
  if (!is_int(gl_dst_factor)) abort(paste0('`gl_dst_factor` must be an integer, not ', friendly_typeof(gl_dst_factor), '.'), call = NULL)
  if (!is_int(gl_equation)) abort(paste0('`gl_equation` must be an integer, not ', friendly_typeof(gl_equation), '.'), call = NULL)
  rl_set_blend_factors_(gl_src_factor, gl_dst_factor, gl_equation)
}

#' Rl Set Blend Factors Separate
#'
#'
#' @param gl_src_rgb An integer.
#' @param gl_dst_rgb An integer.
#' @param gl_src_alpha An integer.
#' @param gl_dst_alpha An integer.
#' @param gl_eq_rgb An integer.
#' @param gl_eq_alpha An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_set_blend_mode(7L)  # RL_BLEND_CUSTOM_SEPARATE
#'   rl_set_blend_factors_separate(770L, 771L, 1L, 771L, 32774L, 32774L)
#'   draw_circle(180L, 150L, 60.0, color_alpha("limegreen", 0.7))
#'   draw_circle(220L, 150L, 60.0, color_alpha("yellow", 0.7))
#'   rl_set_blend_mode(0L)  # restore
#' })
#'
#' @export
rl_set_blend_factors_separate <- function(gl_src_rgb, gl_dst_rgb, gl_src_alpha, gl_dst_alpha, gl_eq_rgb, gl_eq_alpha) {
  if (!is_int(gl_src_rgb)) abort(paste0('`gl_src_rgb` must be an integer, not ', friendly_typeof(gl_src_rgb), '.'), call = NULL)
  if (!is_int(gl_dst_rgb)) abort(paste0('`gl_dst_rgb` must be an integer, not ', friendly_typeof(gl_dst_rgb), '.'), call = NULL)
  if (!is_int(gl_src_alpha)) abort(paste0('`gl_src_alpha` must be an integer, not ', friendly_typeof(gl_src_alpha), '.'), call = NULL)
  if (!is_int(gl_dst_alpha)) abort(paste0('`gl_dst_alpha` must be an integer, not ', friendly_typeof(gl_dst_alpha), '.'), call = NULL)
  if (!is_int(gl_eq_rgb)) abort(paste0('`gl_eq_rgb` must be an integer, not ', friendly_typeof(gl_eq_rgb), '.'), call = NULL)
  if (!is_int(gl_eq_alpha)) abort(paste0('`gl_eq_alpha` must be an integer, not ', friendly_typeof(gl_eq_alpha), '.'), call = NULL)
  rl_set_blend_factors_separate_(gl_src_rgb, gl_dst_rgb, gl_src_alpha, gl_dst_alpha, gl_eq_rgb, gl_eq_alpha)
}

#' Rl Get Version
#'
#'
#' @return A single integer: the OpenGL version in use (0 = software, 1 = OpenGL 1.1, 2 = OpenGL 2.1, 3 = OpenGL 3.3, 4 = OpenGL 4.3).
#'
#' @examples
#' rl_get_version()
#'
#' @export
rl_get_version <- function() {
  rl_get_version_()
}

#' Rl Set Framebuffer Width
#'
#'
#' @param width An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   old <- rl_get_framebuffer_width()
#'   rl_set_framebuffer_width(800L)
#'   rl_set_framebuffer_width(old)
#' })
#'
#' @export
rl_set_framebuffer_width <- function(width) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  rl_set_framebuffer_width_(width)
}

#' Rl Get Framebuffer Width
#'
#'
#' @return A single integer: the width of the default framebuffer in pixels.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_framebuffer_width()
#' })
#'
#' @export
rl_get_framebuffer_width <- function() {
  rl_get_framebuffer_width_()
}

#' Rl Set Framebuffer Height
#'
#'
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   old <- rl_get_framebuffer_height()
#'   rl_set_framebuffer_height(600L)
#'   rl_set_framebuffer_height(old)
#' })
#'
#' @export
rl_set_framebuffer_height <- function(height) {
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  rl_set_framebuffer_height_(height)
}

#' Rl Get Framebuffer Height
#'
#'
#' @return A single integer: the height of the default framebuffer in pixels.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_framebuffer_height()
#' })
#'
#' @export
rl_get_framebuffer_height <- function() {
  rl_get_framebuffer_height_()
}

#' Rl Get Texture Id Default
#'
#'
#' @return A single integer: the OpenGL ID of the default 1x1 white texture.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_texture_id_default()
#' })
#'
#' @export
rl_get_texture_id_default <- function() {
  rl_get_texture_id_default_()
}

#' Rl Get Shader Id Default
#'
#'
#' @return A single integer: the OpenGL ID of the default shader program.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_shader_id_default()
#' })
#'
#' @export
rl_get_shader_id_default <- function() {
  rl_get_shader_id_default_()
}

#' Rl Draw Render Batch Active
#'
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   draw_circle(200L, 150L, 60.0, "tomato")
#'   rl_draw_render_batch_active()  # flush the batch immediately
#'   draw_rectangle(10L, 10L, 50L, 30L, "gold")
#' })
#'
#' @export
rl_draw_render_batch_active <- function() {
  rl_draw_render_batch_active_()
}

#' Rl Check Render Batch Limit
#'
#'
#' @param v_count An integer.
#'
#' @return `TRUE` if the internal render batch was flushed because adding `v_count` more vertices would overflow the buffer, otherwise `FALSE`.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_check_render_batch_limit(3L)  # FALSE: 3 vertices well within batch
#' })
#'
#' @export
rl_check_render_batch_limit <- function(v_count) {
  if (!is_int(v_count)) abort(paste0('`v_count` must be an integer, not ', friendly_typeof(v_count), '.'), call = NULL)
  rl_check_render_batch_limit_(v_count)
}

#' Rl Set Texture
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   id <- rl_get_texture_id_default()
#'   rl_set_texture(id)
#'   rl_set_texture(0L)  # reset to no texture
#' })
#'
#' @export
rl_set_texture <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_set_texture_(id)
}

#' Rl Load Vertex Array
#'
#'
#' @return A single integer: the OpenGL ID of the newly created vertex array object (VAO), or 0 if VAOs are not supported.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   rl_unload_vertex_array(vao)
#' })
#'
#' @export
rl_load_vertex_array <- function() {
  rl_load_vertex_array_()
}

#' Rl Unload Vertex Array
#'
#'
#' @param vao_id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `vao_id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   rl_unload_vertex_array(vao)
#' })
#'
#' @export
rl_unload_vertex_array <- function(vao_id) {
  if (!is_unsigned_int(vao_id)) abort(paste0('`vao_id` must be a non-negative integer, not ', friendly_typeof(vao_id), '.'), call = NULL)
  rl_unload_vertex_array_(vao_id)
}

#' Rl Unload Vertex Buffer
#'
#'
#' @param vbo_id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `vbo_id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   # VBO ID 0 is a no-op in OpenGL (safe to "unload")
#'   rl_unload_vertex_buffer(0L)
#' })
#'
#' @export
rl_unload_vertex_buffer <- function(vbo_id) {
  if (!is_unsigned_int(vbo_id)) abort(paste0('`vbo_id` must be a non-negative integer, not ', friendly_typeof(vbo_id), '.'), call = NULL)
  rl_unload_vertex_buffer_(vbo_id)
}

#' Rl Set Vertex Attribute
#'
#'
#' @param index A non-negative integer.
#' @param comp_size An integer.
#' @param type An integer.
#' @param normalized A logical.
#' @param stride An integer.
#' @param offset An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   rl_enable_vertex_array(vao)
#'   # Describe attribute 0: 3 floats, not normalized, stride 12 bytes, offset 0
#'   rl_set_vertex_attribute(0L, 3L, 5126L, FALSE, 12L, 0L)  # GL_FLOAT = 5126
#'   rl_disable_vertex_array()
#'   rl_unload_vertex_array(vao)
#' })
#'
#' @export
rl_set_vertex_attribute <- function(index, comp_size, type, normalized, stride, offset) {
  if (!is_unsigned_int(index)) abort(paste0('`index` must be a non-negative integer, not ', friendly_typeof(index), '.'), call = NULL)
  if (!is_int(comp_size)) abort(paste0('`comp_size` must be an integer, not ', friendly_typeof(comp_size), '.'), call = NULL)
  if (!is_int(type)) abort(paste0('`type` must be an integer, not ', friendly_typeof(type), '.'), call = NULL)
  if (!is_bool(normalized)) abort(paste0('`normalized` must be a logical, not ', friendly_typeof(normalized), '.'), call = NULL)
  if (!is_int(stride)) abort(paste0('`stride` must be an integer, not ', friendly_typeof(stride), '.'), call = NULL)
  if (!is_int(offset)) abort(paste0('`offset` must be an integer, not ', friendly_typeof(offset), '.'), call = NULL)
  rl_set_vertex_attribute_(index, comp_size, type, normalized, stride, offset)
}

#' Rl Set Vertex Attribute Divisor
#'
#'
#' @param index A non-negative integer.
#' @param divisor An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   rl_enable_vertex_array(vao)
#'   rl_set_vertex_attribute_divisor(1L, 1L)  # attribute 1 advances per instance
#'   rl_set_vertex_attribute_divisor(1L, 0L)  # restore to per-vertex
#'   rl_disable_vertex_array()
#'   rl_unload_vertex_array(vao)
#' })
#'
#' @export
rl_set_vertex_attribute_divisor <- function(index, divisor) {
  if (!is_unsigned_int(index)) abort(paste0('`index` must be a non-negative integer, not ', friendly_typeof(index), '.'), call = NULL)
  if (!is_int(divisor)) abort(paste0('`divisor` must be an integer, not ', friendly_typeof(divisor), '.'), call = NULL)
  rl_set_vertex_attribute_divisor_(index, divisor)
}

#' Rl Draw Vertex Array
#'
#'
#' @param offset An integer.
#' @param count An integer.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   if (vao > 0L) {
#'     rl_enable_vertex_array(vao)
#'     rl_draw_vertex_array(0L, 0L)  # draw 0 vertices (no geometry loaded)
#'     rl_disable_vertex_array()
#'     rl_unload_vertex_array(vao)
#'   }
#' })
#'
#' @export
rl_draw_vertex_array <- function(offset, count) {
  if (!is_int(offset)) abort(paste0('`offset` must be an integer, not ', friendly_typeof(offset), '.'), call = NULL)
  if (!is_int(count)) abort(paste0('`count` must be an integer, not ', friendly_typeof(count), '.'), call = NULL)
  rl_draw_vertex_array_(offset, count)
}

#' Rl Draw Vertex Array Instanced
#'
#'
#' @param offset An integer.
#' @param count An integer.
#' @param instances An integer.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @examplesIf has_display()
#' with_window({
#'   vao <- rl_load_vertex_array()
#'   if (vao > 0L) {
#'     rl_enable_vertex_array(vao)
#'     rl_draw_vertex_array_instanced(0L, 0L, 1L)  # 0 vertices, 1 instance
#'     rl_disable_vertex_array()
#'     rl_unload_vertex_array(vao)
#'   }
#' })
#'
#' @export
rl_draw_vertex_array_instanced <- function(offset, count, instances) {
  if (!is_int(offset)) abort(paste0('`offset` must be an integer, not ', friendly_typeof(offset), '.'), call = NULL)
  if (!is_int(count)) abort(paste0('`count` must be an integer, not ', friendly_typeof(count), '.'), call = NULL)
  if (!is_int(instances)) abort(paste0('`instances` must be an integer, not ', friendly_typeof(instances), '.'), call = NULL)
  rl_draw_vertex_array_instanced_(offset, count, instances)
}

#' Rl Load Texture Depth
#'
#'
#' @param width An integer.
#' @param height An integer.
#' @param use_render_buffer A logical.
#'
#' @return A single integer: the OpenGL ID of the depth texture or renderbuffer created with the given dimensions, or 0 on failure.
#'
#' @examplesIf has_display()
#' with_window({
#'   depth_id <- rl_load_texture_depth(256L, 256L, FALSE)
#'   rl_unload_texture(depth_id)
#' })
#'
#' @export
rl_load_texture_depth <- function(width, height, use_render_buffer) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_bool(use_render_buffer)) abort(paste0('`use_render_buffer` must be a logical, not ', friendly_typeof(use_render_buffer), '.'), call = NULL)
  rl_load_texture_depth_(width, height, use_render_buffer)
}

#' Rl Get Pixel Format Name
#'
#'
#' @param format A non-negative integer.
#'
#' @return A single string: the human-readable name of the pixel `format` (e.g., "PIXELFORMAT_UNCOMPRESSED_R8G8B8A8").
#'
#' @examples
#' rl_get_pixel_format_name(0L)
#'
#' @export
rl_get_pixel_format_name <- function(format) {
  if (!is_unsigned_int(format)) abort(paste0('`format` must be a non-negative integer, not ', friendly_typeof(format), '.'), call = NULL)
  rl_get_pixel_format_name_(format)
}

#' Rl Unload Texture
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(64L, 64L, "red")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   rl_unload_texture(tex$id)
#' })
#'
#' @export
rl_unload_texture <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_unload_texture_(id)
}

#' Rl Load Framebuffer
#'
#'
#' @return A single integer: the OpenGL ID of the newly created empty framebuffer object (FBO), or 0 if creation failed.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   tex_id <- rl_load_texture_depth(256L, 256L, FALSE)
#'   rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth, texture2D, mip 0
#'   complete <- rl_framebuffer_complete(fbo)
#'   rl_unload_texture(tex_id)
#'   rl_unload_framebuffer(fbo)
#'   complete
#' })
#'
#' @export
rl_load_framebuffer <- function() {
  rl_load_framebuffer_()
}

#' Rl Framebuffer Attach
#'
#'
#' @param id A non-negative integer.
#' @param tex_id A non-negative integer.
#' @param attach_type An integer.
#' @param tex_type An integer.
#' @param mip_level An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   tex_id <- rl_load_texture_depth(128L, 128L, FALSE)
#'   rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth attach, texture2D, mip 0
#'   rl_unload_texture(tex_id)
#'   rl_unload_framebuffer(fbo)
#' })
#'
#' @export
rl_framebuffer_attach <- function(id, tex_id, attach_type, tex_type, mip_level) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_unsigned_int(tex_id)) abort(paste0('`tex_id` must be a non-negative integer, not ', friendly_typeof(tex_id), '.'), call = NULL)
  if (!is_int(attach_type)) abort(paste0('`attach_type` must be an integer, not ', friendly_typeof(attach_type), '.'), call = NULL)
  if (!is_int(tex_type)) abort(paste0('`tex_type` must be an integer, not ', friendly_typeof(tex_type), '.'), call = NULL)
  if (!is_int(mip_level)) abort(paste0('`mip_level` must be an integer, not ', friendly_typeof(mip_level), '.'), call = NULL)
  rl_framebuffer_attach_(id, tex_id, attach_type, tex_type, mip_level)
}

#' Rl Framebuffer Complete
#'
#'
#' @param id A non-negative integer.
#'
#' @return `TRUE` if the framebuffer `id` is complete and ready to use, otherwise `FALSE`.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   tex_id <- rl_load_texture_depth(256L, 256L, FALSE)
#'   rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth, texture2D, mip 0
#'   complete <- rl_framebuffer_complete(fbo)
#'   rl_unload_texture(tex_id)
#'   rl_unload_framebuffer(fbo)
#'   complete
#' })
#'
#' @export
rl_framebuffer_complete <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_framebuffer_complete_(id)
}

#' Rl Unload Framebuffer
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   fbo <- rl_load_framebuffer()
#'   tex_id <- rl_load_texture_depth(256L, 256L, FALSE)
#'   rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth, texture2D, mip 0
#'   complete <- rl_framebuffer_complete(fbo)
#'   rl_unload_texture(tex_id)
#'   rl_unload_framebuffer(fbo)
#'   complete
#' })
#'
#' @export
rl_unload_framebuffer <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_unload_framebuffer_(id)
}

#' Rl Resize Framebuffer
#'
#'
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   old_w <- rl_get_framebuffer_width()
#'   old_h <- rl_get_framebuffer_height()
#'   rl_resize_framebuffer(800L, 600L)
#'   rl_resize_framebuffer(old_w, old_h)
#' })
#'
#' @export
rl_resize_framebuffer <- function(width, height) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  rl_resize_framebuffer_(width, height)
}

#' Rl Load Shader
#'
#'
#' @param code A string.
#' @param type An integer.
#'
#' @return A single integer: the OpenGL ID of the compiled shader object, or 0 if compilation failed.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(1.0, 0.5, 0.0, 1.0); }"
#'   ), collapse = "\n")
#'   vs_id <- rl_load_shader(vs_src, 35633L)  # GL_VERTEX_SHADER
#'   fs_id <- rl_load_shader(fs_src, 35632L)  # GL_FRAGMENT_SHADER
#'   rl_unload_shader(vs_id)
#'   rl_unload_shader(fs_id)
#' })
#'
#' @export
rl_load_shader <- function(code, type) {
  if (!is_const_char_pointer(code)) abort(paste0('`code` must be a string, not ', friendly_typeof(code), '.'), call = NULL)
  if (!is_int(type)) abort(paste0('`type` must be an integer, not ', friendly_typeof(type), '.'), call = NULL)
  rl_load_shader_(code, type)
}

#' Rl Load Shader Program
#'
#'
#' @param vs_code A string.
#' @param fs_code A string.
#'
#' @return A single integer: the OpenGL ID of the linked shader program compiled from `vs_code` and `fs_code`, or 0 if compilation or linking failed.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(0.2, 0.6, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   rl_unload_shader_program(prog_id)
#' })
#'
#' @export
rl_load_shader_program <- function(vs_code, fs_code) {
  if (!is_const_char_pointer(vs_code)) abort(paste0('`vs_code` must be a string, not ', friendly_typeof(vs_code), '.'), call = NULL)
  if (!is_const_char_pointer(fs_code)) abort(paste0('`fs_code` must be a string, not ', friendly_typeof(fs_code), '.'), call = NULL)
  rl_load_shader_program_(vs_code, fs_code)
}

#' Rl Load Shader Program Ex
#'
#'
#' @param vs_id A non-negative integer.
#' @param fs_id A non-negative integer.
#'
#' @return A single integer: the OpenGL ID of the linked shader program, or 0 if linking failed.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(1.0, 0.8, 0.2, 1.0); }"
#'   ), collapse = "\n")
#'   vs_id <- rl_load_shader(vs_src, 35633L)
#'   fs_id <- rl_load_shader(fs_src, 35632L)
#'   prog_id <- rl_load_shader_program_ex(vs_id, fs_id)
#'   rl_unload_shader_program(prog_id)
#'   rl_unload_shader(vs_id)
#'   rl_unload_shader(fs_id)
#' })
#'
#' @export
rl_load_shader_program_ex <- function(vs_id, fs_id) {
  if (!is_unsigned_int(vs_id)) abort(paste0('`vs_id` must be a non-negative integer, not ', friendly_typeof(vs_id), '.'), call = NULL)
  if (!is_unsigned_int(fs_id)) abort(paste0('`fs_id` must be a non-negative integer, not ', friendly_typeof(fs_id), '.'), call = NULL)
  rl_load_shader_program_ex_(vs_id, fs_id)
}

#' Rl Load Shader Program Compute
#'
#'
#' @param cs_id A non-negative integer.
#'
#' @return A single integer: the OpenGL ID of the linked compute shader program, or 0 if linking failed.
#'
#' @examplesIf has_display()
#' with_window({
#'   # Compute shaders require OpenGL 4.3 (not available on macOS).
#'   # Passing cs_id=0L is a no-op on unsupported platforms.
#'   prog_id <- rl_load_shader_program_compute(0L)
#'   if (prog_id > 0L) rl_unload_shader_program(prog_id)
#'   prog_id
#' })
#'
#' @export
rl_load_shader_program_compute <- function(cs_id) {
  if (!is_unsigned_int(cs_id)) abort(paste0('`cs_id` must be a non-negative integer, not ', friendly_typeof(cs_id), '.'), call = NULL)
  rl_load_shader_program_compute_(cs_id)
}

#' Rl Unload Shader
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(1.0, 0.5, 0.0, 1.0); }"
#'   ), collapse = "\n")
#'   vs_id <- rl_load_shader(vs_src, 35633L)  # GL_VERTEX_SHADER
#'   fs_id <- rl_load_shader(fs_src, 35632L)  # GL_FRAGMENT_SHADER
#'   rl_unload_shader(vs_id)
#'   rl_unload_shader(fs_id)
#' })
#'
#' @export
rl_unload_shader <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_unload_shader_(id)
}

#' Rl Unload Shader Program
#'
#'
#' @param id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(0.2, 0.6, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   rl_unload_shader_program(prog_id)
#' })
#'
#' @export
rl_unload_shader_program <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_unload_shader_program_(id)
}

#' Rl Get Location Uniform
#'
#'
#' @param id A non-negative integer.
#' @param uniform_name A string.
#'
#' @return A single integer: the location index of uniform `uniform_name` in shader program `id`, or -1 if not found.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(1.0, 1.0, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   loc <- rl_get_location_uniform(prog_id, "mvp")
#'   rl_unload_shader_program(prog_id)
#'   loc
#' })
#'
#' @export
rl_get_location_uniform <- function(id, uniform_name) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_const_char_pointer(uniform_name)) abort(paste0('`uniform_name` must be a string, not ', friendly_typeof(uniform_name), '.'), call = NULL)
  rl_get_location_uniform_(id, uniform_name)
}

#' Rl Get Location Attrib
#'
#'
#' @param id A non-negative integer.
#' @param attrib_name A string.
#'
#' @return A single integer: the location index of vertex attribute `attrib_name` in shader program `id`, or -1 if not found.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(1.0, 1.0, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   loc <- rl_get_location_attrib(prog_id, "vertexPosition")
#'   rl_unload_shader_program(prog_id)
#'   loc
#' })
#'
#' @export
rl_get_location_attrib <- function(id, attrib_name) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_const_char_pointer(attrib_name)) abort(paste0('`attrib_name` must be a string, not ', friendly_typeof(attrib_name), '.'), call = NULL)
  rl_get_location_attrib_(id, attrib_name)
}

#' Rl Set Uniform Matrix
#'
#'
#' @param loc_index An integer.
#' @param mat A 4x4 numeric matrix.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "uniform mat4 mvp;",
#'     "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = vec4(1.0, 1.0, 1.0, 1.0); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   rl_enable_shader(prog_id)
#'   loc <- rl_get_location_uniform(prog_id, "mvp")
#'   rl_set_uniform_matrix(loc, matrix_identity())
#'   rl_disable_shader()
#'   rl_unload_shader_program(prog_id)
#' })
#'
#' @export
rl_set_uniform_matrix <- function(loc_index, mat) {
  if (!is_int(loc_index)) abort(paste0('`loc_index` must be an integer, not ', friendly_typeof(loc_index), '.'), call = NULL)
  if (!is_raylib_matrix(mat)) abort(paste0('`mat` must be a 4x4 numeric matrix, not ', friendly_typeof(mat), '.'), call = NULL)
  rl_set_uniform_matrix_(loc_index, mat)
}

#' Rl Set Uniform Sampler
#'
#'
#' @param loc_index An integer.
#' @param texture_id A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   vs_src <- paste(c(
#'     "#version 330",
#'     "in vec3 vertexPosition;",
#'     "in vec2 vertexTexCoord;",
#'     "uniform mat4 mvp;",
#'     "out vec2 fragTexCoord;",
#'     "void main() { fragTexCoord = vertexTexCoord; gl_Position = mvp * vec4(vertexPosition, 1.0); }"
#'   ), collapse = "\n")
#'   fs_src <- paste(c(
#'     "#version 330",
#'     "uniform sampler2D texture0;",
#'     "in vec2 fragTexCoord;",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = texture(texture0, fragTexCoord); }"
#'   ), collapse = "\n")
#'   prog_id <- rl_load_shader_program(vs_src, fs_src)
#'   rl_enable_shader(prog_id)
#'   loc <- rl_get_location_uniform(prog_id, "texture0")
#'   tex_id <- rl_get_texture_id_default()
#'   rl_set_uniform_sampler(loc, tex_id)
#'   rl_disable_shader()
#'   rl_unload_shader_program(prog_id)
#' })
#'
#' @export
rl_set_uniform_sampler <- function(loc_index, texture_id) {
  if (!is_int(loc_index)) abort(paste0('`loc_index` must be an integer, not ', friendly_typeof(loc_index), '.'), call = NULL)
  if (!is_unsigned_int(texture_id)) abort(paste0('`texture_id` must be a non-negative integer, not ', friendly_typeof(texture_id), '.'), call = NULL)
  rl_set_uniform_sampler_(loc_index, texture_id)
}

#' Rl Compute Shader Dispatch
#'
#'
#' @param group_x A non-negative integer.
#' @param group_y A non-negative integer.
#' @param group_z A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # Compute shaders require OpenGL 4.3 (not available on macOS).
#'   # This call is a no-op on unsupported platforms.
#'   rl_compute_shader_dispatch(1L, 1L, 1L)
#' })
#'
#' @export
rl_compute_shader_dispatch <- function(group_x, group_y, group_z) {
  if (!is_unsigned_int(group_x)) abort(paste0('`group_x` must be a non-negative integer, not ', friendly_typeof(group_x), '.'), call = NULL)
  if (!is_unsigned_int(group_y)) abort(paste0('`group_y` must be a non-negative integer, not ', friendly_typeof(group_y), '.'), call = NULL)
  if (!is_unsigned_int(group_z)) abort(paste0('`group_z` must be a non-negative integer, not ', friendly_typeof(group_z), '.'), call = NULL)
  rl_compute_shader_dispatch_(group_x, group_y, group_z)
}

#' Rl Unload Shader Buffer
#'
#'
#' @param ssbo_id A non-negative integer.
#'
#' @return No return value, called for the side effect of freeing the memory used by `ssbo_id`.
#'
#' @examplesIf has_display()
#' with_window({
#'   # SSBOs require OpenGL 4.3 (not available on macOS).
#'   # Unloading buffer ID 0 is a no-op in OpenGL.
#'   rl_unload_shader_buffer(0L)
#' })
#'
#' @export
rl_unload_shader_buffer <- function(ssbo_id) {
  if (!is_unsigned_int(ssbo_id)) abort(paste0('`ssbo_id` must be a non-negative integer, not ', friendly_typeof(ssbo_id), '.'), call = NULL)
  rl_unload_shader_buffer_(ssbo_id)
}

#' Rl Bind Shader Buffer
#'
#'
#' @param id A non-negative integer.
#' @param index A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # SSBOs require OpenGL 4.3 (not available on macOS).
#'   # Binding buffer ID 0 at index 0 is a no-op on unsupported platforms.
#'   rl_bind_shader_buffer(0L, 0L)
#' })
#'
#' @export
rl_bind_shader_buffer <- function(id, index) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_unsigned_int(index)) abort(paste0('`index` must be a non-negative integer, not ', friendly_typeof(index), '.'), call = NULL)
  rl_bind_shader_buffer_(id, index)
}

#' Rl Copy Shader Buffer
#'
#'
#' @param dest_id A non-negative integer.
#' @param src_id A non-negative integer.
#' @param dest_offset A non-negative integer.
#' @param src_offset A non-negative integer.
#' @param count A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # SSBOs require OpenGL 4.3 (not available on macOS).
#'   # This call is guarded and a no-op on unsupported platforms.
#'   rl_copy_shader_buffer(0L, 0L, 0L, 0L, 0L)
#' })
#'
#' @export
rl_copy_shader_buffer <- function(dest_id, src_id, dest_offset, src_offset, count) {
  if (!is_unsigned_int(dest_id)) abort(paste0('`dest_id` must be a non-negative integer, not ', friendly_typeof(dest_id), '.'), call = NULL)
  if (!is_unsigned_int(src_id)) abort(paste0('`src_id` must be a non-negative integer, not ', friendly_typeof(src_id), '.'), call = NULL)
  if (!is_unsigned_int(dest_offset)) abort(paste0('`dest_offset` must be a non-negative integer, not ', friendly_typeof(dest_offset), '.'), call = NULL)
  if (!is_unsigned_int(src_offset)) abort(paste0('`src_offset` must be a non-negative integer, not ', friendly_typeof(src_offset), '.'), call = NULL)
  if (!is_unsigned_int(count)) abort(paste0('`count` must be a non-negative integer, not ', friendly_typeof(count), '.'), call = NULL)
  rl_copy_shader_buffer_(dest_id, src_id, dest_offset, src_offset, count)
}

#' Rl Get Shader Buffer Size
#'
#'
#' @param id A non-negative integer.
#'
#' @return A single integer: the size of shader storage buffer object (SSBO) `id` in bytes, or 0 if unavailable (requires OpenGL 4.3).
#'
#' @examplesIf has_display()
#' with_window({
#'   # SSBOs require OpenGL 4.3 (not available on macOS).
#'   # Returns 0 on unsupported platforms.
#'   rl_get_shader_buffer_size(0L)
#' })
#'
#' @export
rl_get_shader_buffer_size <- function(id) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  rl_get_shader_buffer_size_(id)
}

#' Rl Bind Image Texture
#'
#'
#' @param id A non-negative integer.
#' @param index A non-negative integer.
#' @param format An integer.
#' @param readonly A logical.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   # Image textures require OpenGL 4.3 (not available on macOS).
#'   # This call is a no-op on unsupported platforms.
#'   id <- rl_get_texture_id_default()
#'   rl_bind_image_texture(id, 0L, 7L, TRUE)  # format 7 = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
#' })
#'
#' @export
rl_bind_image_texture <- function(id, index, format, readonly) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_unsigned_int(index)) abort(paste0('`index` must be a non-negative integer, not ', friendly_typeof(index), '.'), call = NULL)
  if (!is_int(format)) abort(paste0('`format` must be an integer, not ', friendly_typeof(format), '.'), call = NULL)
  if (!is_bool(readonly)) abort(paste0('`readonly` must be a logical, not ', friendly_typeof(readonly), '.'), call = NULL)
  rl_bind_image_texture_(id, index, format, readonly)
}

#' Rl Get Matrix Modelview
#'
#'
#' @return A 4 x 4 numeric matrix: the current modelview matrix from the rlgl internal state.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_matrix_modelview()
#' })
#'
#' @export
rl_get_matrix_modelview <- function() {
  rl_get_matrix_modelview_()
}

#' Rl Get Matrix Projection
#'
#'
#' @return A 4 x 4 numeric matrix: the current projection matrix from the rlgl internal state.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_matrix_projection()
#' })
#'
#' @export
rl_get_matrix_projection <- function() {
  rl_get_matrix_projection_()
}

#' Rl Get Matrix Transform
#'
#'
#' @return A 4 x 4 numeric matrix: the current transform matrix from the rlgl internal state.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_get_matrix_transform()
#' })
#'
#' @export
rl_get_matrix_transform <- function() {
  rl_get_matrix_transform_()
}

#' Rl Get Matrix Projection Stereo
#'
#'
#' @param eye An integer.
#'
#' @return A 4 x 4 numeric matrix: the projection matrix for stereo eye `eye` (0 = left, 1 = right).
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   proj <- rl_get_matrix_projection_stereo(0L)  # left eye
#'   rl_disable_stereo_render()
#'   proj
#' })
#'
#' @export
rl_get_matrix_projection_stereo <- function(eye) {
  if (!is_int(eye)) abort(paste0('`eye` must be an integer, not ', friendly_typeof(eye), '.'), call = NULL)
  rl_get_matrix_projection_stereo_(eye)
}

#' Rl Get Matrix View Offset Stereo
#'
#'
#' @param eye An integer.
#'
#' @return A 4 x 4 numeric matrix: the view offset matrix for stereo eye `eye` (0 = left, 1 = right).
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   offset <- rl_get_matrix_view_offset_stereo(1L)  # right eye
#'   rl_disable_stereo_render()
#'   offset
#' })
#'
#' @export
rl_get_matrix_view_offset_stereo <- function(eye) {
  if (!is_int(eye)) abort(paste0('`eye` must be an integer, not ', friendly_typeof(eye), '.'), call = NULL)
  rl_get_matrix_view_offset_stereo_(eye)
}

#' Rl Set Matrix Projection
#'
#'
#' @param proj A 4x4 numeric matrix.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   saved <- rl_get_matrix_projection()
#'   ortho <- matrix_ortho(0.0, 400.0, 300.0, 0.0, -1.0, 1.0)
#'   rl_set_matrix_projection(ortho)
#'   rl_set_matrix_projection(saved)
#' })
#'
#' @export
rl_set_matrix_projection <- function(proj) {
  if (!is_raylib_matrix(proj)) abort(paste0('`proj` must be a 4x4 numeric matrix, not ', friendly_typeof(proj), '.'), call = NULL)
  rl_set_matrix_projection_(proj)
}

#' Rl Set Matrix Modelview
#'
#'
#' @param view A 4x4 numeric matrix.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   saved <- rl_get_matrix_modelview()
#'   rl_set_matrix_modelview(matrix_identity())
#'   rl_set_matrix_modelview(saved)
#' })
#'
#' @export
rl_set_matrix_modelview <- function(view) {
  if (!is_raylib_matrix(view)) abort(paste0('`view` must be a 4x4 numeric matrix, not ', friendly_typeof(view), '.'), call = NULL)
  rl_set_matrix_modelview_(view)
}

#' Rl Set Matrix Projection Stereo
#'
#'
#' @param right A 4x4 numeric matrix.
#' @param left A 4x4 numeric matrix.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   right_proj <- matrix_identity()
#'   left_proj  <- matrix_identity()
#'   rl_set_matrix_projection_stereo(right_proj, left_proj)
#'   rl_disable_stereo_render()
#' })
#'
#' @export
rl_set_matrix_projection_stereo <- function(right, left) {
  if (!is_raylib_matrix(right)) abort(paste0('`right` must be a 4x4 numeric matrix, not ', friendly_typeof(right), '.'), call = NULL)
  if (!is_raylib_matrix(left)) abort(paste0('`left` must be a 4x4 numeric matrix, not ', friendly_typeof(left), '.'), call = NULL)
  rl_set_matrix_projection_stereo_(right, left)
}

#' Rl Set Matrix View Offset Stereo
#'
#'
#' @param right A 4x4 numeric matrix.
#' @param left A 4x4 numeric matrix.
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' with_window({
#'   rl_enable_stereo_render()
#'   # Shift the view of each eye by half the distance between the eyes
#'   rl_set_matrix_view_offset_stereo(matrix_translate(-0.032, 0, 0), matrix_translate(0.032, 0, 0))
#'   rl_disable_stereo_render()
#'   rl_is_stereo_render_enabled()
#' })
#'
#' @export
rl_set_matrix_view_offset_stereo <- function(right, left) {
  if (!is_raylib_matrix(right)) abort(paste0('`right` must be a 4x4 numeric matrix, not ', friendly_typeof(right), '.'), call = NULL)
  if (!is_raylib_matrix(left)) abort(paste0('`left` must be a 4x4 numeric matrix, not ', friendly_typeof(left), '.'), call = NULL)
  rl_set_matrix_view_offset_stereo_(right, left)
}

#' Rl Load Draw Cube
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   rl_load_draw_cube()
#' })
#'
#' @export
rl_load_draw_cube <- function() {
  rl_load_draw_cube_()
}

#' Rl Load Draw Quad
#'
#'
#' @return No return value, called for side effects.
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("darkgray")
#'   rl_load_draw_quad()
#' })
#'
#' @export
rl_load_draw_quad <- function() {
  rl_load_draw_quad_()
}

