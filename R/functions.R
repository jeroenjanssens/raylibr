# Do not edit by hand.

# Vectorization helpers for draw_* functions
.vec_len <- function(x) if (is.matrix(x)) nrow(x) else 1L
.vec_recycle <- function(x, n, nc) {
  if (is.matrix(x) && nrow(x) == n) return(x)
  if (!is.matrix(x)) x <- matrix(x, nrow = 1)
  matrix(rep(t(x), length.out = n * nc), ncol = nc, byrow = TRUE)
}
.color_len <- function(x) {
  if (is.list(x) && !inherits(x, "color") && !identical(names(x), c("r", "g", "b", "a"))) length(x)
  else if (is.character(x)) length(x)
  else 1L
}
.color_recycle <- function(x, n) {
  cl <- .color_len(x)
  if (is.character(x)) as.list(rep(x, length.out = n))
  else if (cl > 1L) rep(x, length.out = n)
  else rep(list(x), length.out = n)
}
.struct_len <- function(x) if (is.list(x) && is.null(attr(x, "class"))) length(x) else 1L
.struct_recycle <- function(x, n) {
  if (.struct_len(x) > 1L) rep(x, length.out = n)
  else rep(list(x), length.out = n)
}

#' Init Window
#'
#' Initialize window and OpenGL context.
#'
#' @param width An integer.
#' @param height An integer.
#' @param title A string.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void InitWindow(int width, int height, const char * title);
#' ```
#'
#' @eval .family_seealso("init_window")
#'
#' @examplesIf has_display()
#' set_config_flags(flag$window_hidden)
#' init_window(640L, 480L, "raylibr")
#' is_window_ready()
#' close_window()
#'
#' @export
init_window <- function(width = 640L, height = 480L, title = "raylibr") {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_const_char_pointer(title)) abort(paste0('`title` must be a string, not ', friendly_typeof(title), '.'), call = NULL)
  init_window_(width, height, title)
}

#' Close Window
#'
#' Close window and unload OpenGL context.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void CloseWindow(void);
#' ```
#'
#' @eval .family_seealso("close_window")
#'
#' @examplesIf has_display()
#' set_config_flags(flag$window_hidden)
#' init_window(640L, 480L, "raylibr")
#' is_window_ready()
#' close_window()
#'
#' @export
close_window <- function() {
  close_window_()
}

#' Window Should Close
#'
#' Check if application should close (KEY_ESCAPE pressed or windows close icon clicked).
#'
#'
#' @return `TRUE` if the application should exit (the user closed the window or pressed KEY_ESCAPE), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool WindowShouldClose(void);
#' ```
#'
#' @eval .family_seealso("window_should_close")
#'
#' @examples
#' window_should_close()
#'
#' @export
window_should_close <- function() {
  window_should_close_()
}

#' Is Window Ready
#'
#' Check if window has been initialized successfully.
#'
#'
#' @return `TRUE` if the window has been initialized successfully, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowReady(void);
#' ```
#'
#' @eval .family_seealso("is_window_ready")
#'
#' @examples
#' is_window_ready()
#'
#' @export
is_window_ready <- function() {
  is_window_ready_()
}

#' Is Window Fullscreen
#'
#' Check if window is currently fullscreen.
#'
#'
#' @return `TRUE` if the window is in fullscreen mode, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowFullscreen(void);
#' ```
#'
#' @eval .family_seealso("is_window_fullscreen")
#'
#' @examples
#' is_window_fullscreen()
#'
#' @export
is_window_fullscreen <- function() {
  is_window_fullscreen_()
}

#' Is Window Hidden
#'
#' Check if window is currently hidden.
#'
#'
#' @return `TRUE` if the window is currently hidden, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowHidden(void);
#' ```
#'
#' @eval .family_seealso("is_window_hidden")
#'
#' @examples
#' is_window_hidden()
#'
#' @export
is_window_hidden <- function() {
  is_window_hidden_()
}

#' Is Window Minimized
#'
#' Check if window is currently minimized.
#'
#'
#' @return `TRUE` if the window is currently minimized (iconified), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowMinimized(void);
#' ```
#'
#' @eval .family_seealso("is_window_minimized")
#'
#' @examples
#' is_window_minimized()
#'
#' @export
is_window_minimized <- function() {
  is_window_minimized_()
}

#' Is Window Maximized
#'
#' Check if window is currently maximized.
#'
#'
#' @return `TRUE` if the window is currently maximized, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowMaximized(void);
#' ```
#'
#' @eval .family_seealso("is_window_maximized")
#'
#' @examples
#' is_window_maximized()
#'
#' @export
is_window_maximized <- function() {
  is_window_maximized_()
}

#' Is Window Focused
#'
#' Check if window is currently focused.
#'
#'
#' @return `TRUE` if the window currently has input focus, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowFocused(void);
#' ```
#'
#' @eval .family_seealso("is_window_focused")
#'
#' @examples
#' is_window_focused()
#'
#' @export
is_window_focused <- function() {
  is_window_focused_()
}

#' Is Window Resized
#'
#' Check if window has been resized last frame.
#'
#'
#' @return `TRUE` if the window was resized during the previous frame, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowResized(void);
#' ```
#'
#' @eval .family_seealso("is_window_resized")
#'
#' @examples
#' is_window_resized()
#'
#' @export
is_window_resized <- function() {
  is_window_resized_()
}

#' Is Window State
#'
#' Check if one specific window flag is enabled.
#'
#' @param flag A non-negative integer.
#'
#' @return `TRUE` if the window flag `flag` is currently enabled, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWindowState(unsigned int flag);
#' ```
#'
#' @eval .family_seealso("is_window_state")
#'
#' @examples
#' is_window_state(0L)
#'
#' @export
is_window_state <- function(flag) {
  if (!is_unsigned_int(flag)) abort(paste0('`flag` must be a non-negative integer, not ', friendly_typeof(flag), '.'), call = NULL)
  is_window_state_(flag)
}

#' Set Window State
#'
#' Set window configuration state using flags.
#'
#' @param flags A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowState(unsigned int flags);
#' ```
#'
#' @eval .family_seealso("set_window_state")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_state(flag$window_always_run)
#'   is_window_state(flag$window_always_run)
#' })
#'
#' @export
set_window_state <- function(flags) {
  if (!is_unsigned_int(flags)) abort(paste0('`flags` must be a non-negative integer, not ', friendly_typeof(flags), '.'), call = NULL)
  set_window_state_(flags)
}

#' Clear Window State
#'
#' Clear window configuration state flags.
#'
#' @param flags A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ClearWindowState(unsigned int flags);
#' ```
#'
#' @eval .family_seealso("clear_window_state")
#'
#' @examples
#' clear_window_state(0L)
#'
#' @export
clear_window_state <- function(flags) {
  if (!is_unsigned_int(flags)) abort(paste0('`flags` must be a non-negative integer, not ', friendly_typeof(flags), '.'), call = NULL)
  clear_window_state_(flags)
}

#' Toggle Fullscreen
#'
#' Toggle window state: fullscreen/windowed, resizes monitor to match window resolution.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ToggleFullscreen(void);
#' ```
#'
#' @eval .family_seealso("toggle_fullscreen")
#'
#' @examplesIf interactive() && has_display()
#' with_window({
#'   toggle_fullscreen()
#'   toggle_fullscreen()
#' })
#'
#' @export
toggle_fullscreen <- function() {
  toggle_fullscreen_()
}

#' Toggle Borderless Windowed
#'
#' Toggle window state: borderless windowed, resizes window to match monitor resolution.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ToggleBorderlessWindowed(void);
#' ```
#'
#' @eval .family_seealso("toggle_borderless_windowed")
#'
#' @examplesIf interactive() && has_display()
#' with_window({
#'   toggle_borderless_windowed()
#'   toggle_borderless_windowed()
#' })
#'
#' @export
toggle_borderless_windowed <- function() {
  toggle_borderless_windowed_()
}

#' Maximize Window
#'
#' Set window state: maximized, if resizable.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void MaximizeWindow(void);
#' ```
#'
#' @eval .family_seealso("maximize_window")
#'
#' @examplesIf has_display()
#' with_window({
#'   maximize_window()
#'   restore_window()
#' })
#'
#' @export
maximize_window <- function() {
  maximize_window_()
}

#' Minimize Window
#'
#' Set window state: minimized, if resizable.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void MinimizeWindow(void);
#' ```
#'
#' @eval .family_seealso("minimize_window")
#'
#' @examplesIf has_display()
#' with_window({
#'   minimize_window()
#'   restore_window()
#' })
#'
#' @export
minimize_window <- function() {
  minimize_window_()
}

#' Restore Window
#'
#' Restore window from being minimized/maximized.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void RestoreWindow(void);
#' ```
#'
#' @eval .family_seealso("restore_window")
#'
#' @examplesIf has_display()
#' with_window({
#'   maximize_window()
#'   restore_window()
#' })
#'
#' @export
restore_window <- function() {
  restore_window_()
}

#' Set Window Icon
#'
#' Set icon for window (single image, RGBA 32bit).
#'
#' @param image An image.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowIcon(Image image);
#' ```
#'
#' @eval .family_seealso("set_window_icon")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(32L, 32L, "blue")
#'   set_window_icon(img)
#'   unload_image(img)
#' })
#'
#' @export
set_window_icon <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  set_window_icon_(image)
}

#' Set Window Title
#'
#' Set title for window.
#'
#' @param title A string.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowTitle(const char * title);
#' ```
#'
#' @eval .family_seealso("set_window_title")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_title("My Raylib Window")
#' })
#'
#' @export
set_window_title <- function(title) {
  if (!is_const_char_pointer(title)) abort(paste0('`title` must be a string, not ', friendly_typeof(title), '.'), call = NULL)
  set_window_title_(title)
}

#' Set Window Position
#'
#' Set window position on screen.
#'
#' @param x An integer.
#' @param y An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowPosition(int x, int y);
#' ```
#'
#' @eval .family_seealso("set_window_position")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_position(100L, 100L)
#' })
#'
#' @export
set_window_position <- function(x, y) {
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  set_window_position_(x, y)
}

#' Set Window Monitor
#'
#' Set monitor for the current window.
#'
#' @param monitor An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowMonitor(int monitor);
#' ```
#'
#' @eval .family_seealso("set_window_monitor")
#'
#' @examplesIf interactive() && has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   set_window_monitor(m)
#' })
#'
#' @export
set_window_monitor <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  set_window_monitor_(monitor)
}

#' Set Window Min Size
#'
#' Set window minimum dimensions (for FLAG_WINDOW_RESIZABLE).
#'
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowMinSize(int width, int height);
#' ```
#'
#' @eval .family_seealso("set_window_min_size")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_state(flag$window_resizable)
#'   set_window_min_size(320L, 240L)
#' })
#'
#' @export
set_window_min_size <- function(width, height) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  set_window_min_size_(width, height)
}

#' Set Window Max Size
#'
#' Set window maximum dimensions (for FLAG_WINDOW_RESIZABLE).
#'
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowMaxSize(int width, int height);
#' ```
#'
#' @eval .family_seealso("set_window_max_size")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_state(flag$window_resizable)
#'   set_window_max_size(1920L, 1080L)
#' })
#'
#' @export
set_window_max_size <- function(width, height) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  set_window_max_size_(width, height)
}

#' Set Window Size
#'
#' Set window dimensions.
#'
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowSize(int width, int height);
#' ```
#'
#' @eval .family_seealso("set_window_size")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_size(800L, 600L)
#'   c(get_screen_width(), get_screen_height())
#' })
#'
#' @export
set_window_size <- function(width, height) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  set_window_size_(width, height)
}

#' Set Window Opacity
#'
#' Set window opacity \\[0.0f..1.0f\\].
#'
#' @param opacity A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowOpacity(float opacity);
#' ```
#'
#' @eval .family_seealso("set_window_opacity")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_opacity(0.8)
#' })
#'
#' @export
set_window_opacity <- function(opacity) {
  if (!is_float(opacity)) abort(paste0('`opacity` must be a number, not ', friendly_typeof(opacity), '.'), call = NULL)
  set_window_opacity_(opacity)
}

#' Set Window Focused
#'
#' Set window focused.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetWindowFocused(void);
#' ```
#'
#' @eval .family_seealso("set_window_focused")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_window_focused()
#' })
#'
#' @export
set_window_focused <- function() {
  set_window_focused_()
}

#' Get Screen Width
#'
#' Get current screen width.
#'
#'
#' @return A single integer: the current screen (window) width in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetScreenWidth(void);
#' ```
#'
#' @eval .family_seealso("get_screen_width")
#'
#' @examples
#' get_screen_width()
#'
#' @export
get_screen_width <- function() {
  get_screen_width_()
}

#' Get Screen Height
#'
#' Get current screen height.
#'
#'
#' @return A single integer: the current screen (window) height in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetScreenHeight(void);
#' ```
#'
#' @eval .family_seealso("get_screen_height")
#'
#' @examples
#' get_screen_height()
#'
#' @export
get_screen_height <- function() {
  get_screen_height_()
}

#' Get Render Width
#'
#' Get current render width (it considers HiDPI).
#'
#'
#' @return A single integer: the current render surface width in pixels, accounting for HiDPI scaling.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetRenderWidth(void);
#' ```
#'
#' @eval .family_seealso("get_render_width")
#'
#' @examples
#' get_render_width()
#'
#' @export
get_render_width <- function() {
  get_render_width_()
}

#' Get Render Height
#'
#' Get current render height (it considers HiDPI).
#'
#'
#' @return A single integer: the current render surface height in pixels, accounting for HiDPI scaling.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetRenderHeight(void);
#' ```
#'
#' @eval .family_seealso("get_render_height")
#'
#' @examples
#' get_render_height()
#'
#' @export
get_render_height <- function() {
  get_render_height_()
}

#' Get Monitor Count
#'
#' Get number of connected monitors.
#'
#'
#' @return A single integer: the number of monitors currently connected.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMonitorCount(void);
#' ```
#'
#' @eval .family_seealso("get_monitor_count")
#'
#' @examplesIf has_display()
#' with_window({
#'   get_monitor_count()
#' })
#'
#' @export
get_monitor_count <- function() {
  get_monitor_count_()
}

#' Get Current Monitor
#'
#' Get current monitor where window is placed.
#'
#'
#' @return A single integer: the index of the monitor on which the current window is placed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetCurrentMonitor(void);
#' ```
#'
#' @eval .family_seealso("get_current_monitor")
#'
#' @examplesIf has_display()
#' with_window({
#'   get_current_monitor()
#' })
#'
#' @export
get_current_monitor <- function() {
  get_current_monitor_()
}

#' Get Monitor Position
#'
#' Get specified monitor position.
#'
#' @param monitor An integer.
#'
#' @return A numeric vector of length 2 (x, y): the position of `monitor`'s top-left corner on the virtual desktop in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetMonitorPosition(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_position")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_position(m)
#' })
#'
#' @export
get_monitor_position <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_position_(monitor)
}

#' Get Monitor Width
#'
#' Get specified monitor width (current video mode used by monitor).
#'
#' @param monitor An integer.
#'
#' @return A single integer: the width of `monitor` in pixels (current video mode).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMonitorWidth(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_width")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_width(m)
#' })
#'
#' @export
get_monitor_width <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_width_(monitor)
}

#' Get Monitor Height
#'
#' Get specified monitor height (current video mode used by monitor).
#'
#' @param monitor An integer.
#'
#' @return A single integer: the height of `monitor` in pixels (current video mode).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMonitorHeight(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_height")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_height(m)
#' })
#'
#' @export
get_monitor_height <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_height_(monitor)
}

#' Get Monitor Physical Width
#'
#' Get specified monitor physical width in millimetres.
#'
#' @param monitor An integer.
#'
#' @return A single integer: the physical width of `monitor` in millimetres.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMonitorPhysicalWidth(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_physical_width")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_physical_width(m)
#' })
#'
#' @export
get_monitor_physical_width <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_physical_width_(monitor)
}

#' Get Monitor Physical Height
#'
#' Get specified monitor physical height in millimetres.
#'
#' @param monitor An integer.
#'
#' @return A single integer: the physical height of `monitor` in millimetres.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMonitorPhysicalHeight(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_physical_height")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_physical_height(m)
#' })
#'
#' @export
get_monitor_physical_height <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_physical_height_(monitor)
}

#' Get Monitor Refresh Rate
#'
#' Get specified monitor refresh rate.
#'
#' @param monitor An integer.
#'
#' @return A single integer: the refresh rate of `monitor` in hertz.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMonitorRefreshRate(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_refresh_rate")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_refresh_rate(m)
#' })
#'
#' @export
get_monitor_refresh_rate <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_refresh_rate_(monitor)
}

#' Get Window Position
#'
#' Get window position XY on monitor.
#'
#'
#' @return A numeric vector of length 2 (x, y): the position of the window's top-left corner on the monitor in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetWindowPosition(void);
#' ```
#'
#' @eval .family_seealso("get_window_position")
#'
#' @examplesIf has_display()
#' with_window({
#'   get_window_position()
#' })
#'
#' @export
get_window_position <- function() {
  get_window_position_()
}

#' Get Window Scale Dpi
#'
#' Get window scale DPI factor.
#'
#'
#' @return A numeric vector of length 2 (x, y): the DPI scaling factor of the window in the X and Y directions (e.g., 2.0 on a Retina display).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetWindowScaleDPI(void);
#' ```
#'
#' @eval .family_seealso("get_window_scale_dpi")
#'
#' @examplesIf has_display()
#' with_window({
#'   get_window_scale_dpi()
#' })
#'
#' @export
get_window_scale_dpi <- function() {
  get_window_scale_dpi_()
}

#' Get Monitor Name
#'
#' Get the human-readable, UTF-8 encoded name of the specified monitor.
#'
#' @param monitor An integer.
#'
#' @return A single string: the human-readable name of `monitor` (UTF-8 encoded).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetMonitorName(int monitor);
#' ```
#'
#' @eval .family_seealso("get_monitor_name")
#'
#' @examplesIf has_display()
#' with_window({
#'   m <- get_current_monitor()
#'   get_monitor_name(m)
#' })
#'
#' @export
get_monitor_name <- function(monitor) {
  if (!is_int(monitor)) abort(paste0('`monitor` must be an integer, not ', friendly_typeof(monitor), '.'), call = NULL)
  get_monitor_name_(monitor)
}

#' Set Clipboard Text
#'
#' Set clipboard text content.
#'
#' @param text A string.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetClipboardText(const char * text);
#' ```
#'
#' @eval .family_seealso("set_clipboard_text")
#'
#' @examplesIf interactive() && has_display()
#' with_window({
#'   set_clipboard_text("hello raylib")
#' })
#'
#' @export
set_clipboard_text <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  set_clipboard_text_(text)
}

#' Get Clipboard Text
#'
#' Get clipboard text content.
#'
#'
#' @return A single string: the current clipboard text content, or an empty string if the clipboard contains no text.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetClipboardText(void);
#' ```
#'
#' @eval .family_seealso("get_clipboard_text")
#'
#' @examplesIf interactive() && has_display()
#' with_window({
#'   get_clipboard_text()
#' })
#'
#' @export
get_clipboard_text <- function() {
  get_clipboard_text_()
}

#' Get Clipboard Image
#'
#' Get clipboard image content.
#'
#'
#' @return An object of class `image`: the current clipboard image content, or an image with no data if the clipboard does not contain an image. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GetClipboardImage(void);
#' ```
#'
#' @eval .family_seealso("get_clipboard_image")
#'
#' @examplesIf interactive() && has_display()
#' # Reading the clipboard requires an active user session; guarded accordingly.
#' with_window({
#'   img <- get_clipboard_image()
#'   if (is_image_valid(img)) {
#'     unload_image(img)
#'     TRUE
#'   } else {
#'     FALSE
#'   }
#' })
#'
#' @export
get_clipboard_image <- function() {
  get_clipboard_image_()
}

#' Enable Event Waiting
#'
#' Enable waiting for events on EndDrawing(), no automatic event polling.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EnableEventWaiting(void);
#' ```
#'
#' @eval .family_seealso("enable_event_waiting")
#'
#' @examples
#' enable_event_waiting()
#'
#' @export
enable_event_waiting <- function() {
  enable_event_waiting_()
}

#' Disable Event Waiting
#'
#' Disable waiting for events on EndDrawing(), automatic events polling.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DisableEventWaiting(void);
#' ```
#'
#' @eval .family_seealso("disable_event_waiting")
#'
#' @examples
#' disable_event_waiting()
#'
#' @export
disable_event_waiting <- function() {
  disable_event_waiting_()
}

#' Show Cursor
#'
#' Show cursor.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ShowCursor(void);
#' ```
#'
#' @eval .family_seealso("show_cursor")
#'
#' @examplesIf has_display()
#' with_window({
#'   hide_cursor()
#'   show_cursor()
#' })
#'
#' @export
show_cursor <- function() {
  show_cursor_()
}

#' Hide Cursor
#'
#' Hide cursor.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void HideCursor(void);
#' ```
#'
#' @eval .family_seealso("hide_cursor")
#'
#' @examplesIf has_display()
#' with_window({
#'   hide_cursor()
#'   show_cursor()
#' })
#'
#' @export
hide_cursor <- function() {
  hide_cursor_()
}

#' Is Cursor Hidden
#'
#' Check if cursor is not visible.
#'
#'
#' @return `TRUE` if the cursor is currently hidden, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsCursorHidden(void);
#' ```
#'
#' @eval .family_seealso("is_cursor_hidden")
#'
#' @examples
#' is_cursor_hidden()
#'
#' @export
is_cursor_hidden <- function() {
  is_cursor_hidden_()
}

#' Enable Cursor
#'
#' Enable cursor (unlock cursor).
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EnableCursor(void);
#' ```
#'
#' @eval .family_seealso("enable_cursor")
#'
#' @examplesIf has_display()
#' with_window({
#'   disable_cursor()
#'   enable_cursor()
#' })
#'
#' @export
enable_cursor <- function() {
  enable_cursor_()
}

#' Disable Cursor
#'
#' Disable cursor (lock cursor).
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DisableCursor(void);
#' ```
#'
#' @eval .family_seealso("disable_cursor")
#'
#' @examplesIf has_display()
#' with_window({
#'   disable_cursor()
#'   enable_cursor()
#' })
#'
#' @export
disable_cursor <- function() {
  disable_cursor_()
}

#' Is Cursor On Screen
#'
#' Check if cursor is on the screen.
#'
#'
#' @return `TRUE` if the cursor is currently over the window area, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsCursorOnScreen(void);
#' ```
#'
#' @eval .family_seealso("is_cursor_on_screen")
#'
#' @examples
#' is_cursor_on_screen()
#'
#' @export
is_cursor_on_screen <- function() {
  is_cursor_on_screen_()
}

#' Clear Background
#'
#' Clear background (framebuffer) to color.
#'
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ClearBackground(Color color);
#' ```
#'
#' @eval .family_seealso("clear_background")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   clear_background("skyblue")
#'   draw_text("clear_background()", 60L, 100L, 20L, "white")
#' })
#'
#' @export
clear_background <- function(color = "white") {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  clear_background_(color)
}

#' Begin Drawing
#'
#' Begin canvas (framebuffer) drawing.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginDrawing(void);
#' ```
#'
#' @eval .family_seealso("begin_drawing")
#'
#' @examplesIf has_display()
#' with_window({
#'   begin_drawing()
#'   clear_background("navy")
#'   draw_text("One frame rendered", 40L, 80L, 20L, "white")
#'   end_drawing()
#'   load_image_from_screen()
#' })
#'
#' @export
begin_drawing <- function() {
  begin_drawing_()
}

#' End Drawing
#'
#' End canvas (framebuffer) drawing and swap buffers (double buffering).
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndDrawing(void);
#' ```
#'
#' @eval .family_seealso("end_drawing")
#'
#' @examplesIf has_display()
#' with_window({
#'   begin_drawing()
#'   clear_background("navy")
#'   draw_text("One frame rendered", 40L, 80L, 20L, "white")
#'   end_drawing()
#'   load_image_from_screen()
#' })
#'
#' @export
end_drawing <- function() {
  end_drawing_()
}

#' Begin Mode 2d
#'
#' Begin 2D mode with custom camera (2D).
#'
#' @param camera A camera_2d.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginMode2D(Camera2D camera);
#' ```
#'
#' @eval .family_seealso("begin_mode_2d")
#'
#' @examplesIf has_display()
#' cam <- camera_2d(c(320, 240), c(0, 0), zoom = 2.0)
#' raylibr_screenshot(function() {
#'   begin_mode_2d(cam)
#'   draw_circle(0L, 0L, 20.0, "coral")
#'   draw_rectangle(-15L, 60L, 30L, 30L, "steelblue")
#'   end_mode_2d()
#' })
#'
#' @export
begin_mode_2d <- function(camera) {
  if (!is_camera_2d(camera)) abort(paste0('`camera` must be a camera_2d, not ', friendly_typeof(camera), '.'), call = NULL)
  begin_mode_2d_(camera)
}

#' End Mode 2d
#'
#' End 2D mode with custom camera.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndMode2D(void);
#' ```
#'
#' @eval .family_seealso("end_mode_2d")
#'
#' @examplesIf has_display()
#' cam <- camera_2d(c(320, 240), c(0, 0), zoom = 2.0)
#' raylibr_screenshot(function() {
#'   begin_mode_2d(cam)
#'   draw_circle(0L, 0L, 20.0, "coral")
#'   draw_rectangle(-15L, 60L, 30L, 30L, "steelblue")
#'   end_mode_2d()
#' })
#'
#' @export
end_mode_2d <- function() {
  end_mode_2d_()
}

#' Begin Mode 3d
#'
#' Begin 3D mode with custom camera (3D).
#'
#' @param camera A camera_3d.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginMode3D(Camera3D camera);
#' ```
#'
#' @eval .family_seealso("begin_mode_3d")
#'
#' @examplesIf has_display()
#' cam <- camera_3d(c(4, 4, 4))
#' raylibr_screenshot(function() {
#'   begin_mode_3d(cam)
#'   draw_grid(10L, 1.0)
#'   draw_sphere(c(0, 1, 0), 0.5, "red")
#'   end_mode_3d()
#' })
#'
#' @export
begin_mode_3d <- function(camera) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  begin_mode_3d_(camera)
}

#' End Mode 3d
#'
#' End 3D mode and returns to default 2D orthographic mode.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndMode3D(void);
#' ```
#'
#' @eval .family_seealso("end_mode_3d")
#'
#' @examplesIf has_display()
#' cam <- camera_3d(c(4, 4, 4))
#' raylibr_screenshot(function() {
#'   begin_mode_3d(cam)
#'   draw_grid(10L, 1.0)
#'   draw_sphere(c(0, 1, 0), 0.5, "red")
#'   end_mode_3d()
#' })
#'
#' @export
end_mode_3d <- function() {
  end_mode_3d_()
}

#' Begin Texture Mode
#'
#' Begin drawing to render texture.
#'
#' @param target A render texture.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginTextureMode(RenderTexture2D target);
#' ```
#'
#' @eval .family_seealso("begin_texture_mode")
#'
#' @examplesIf has_display()
#' with_window({
#'   rt <- load_render_texture(200L, 150L)
#'   begin_texture_mode(rt)
#'   clear_background("navy")
#'   draw_circle(100L, 75L, 50.0, "gold")
#'   end_texture_mode()
#'   out <- raylibr_screenshot(function() draw_texture(rt$texture, 0L, 0L, "white"))
#'   unload_render_texture(rt)
#'   out
#' })
#'
#' @export
begin_texture_mode <- function(target) {
  if (!is_render_texture(target)) abort(paste0('`target` must be a render texture, not ', friendly_typeof(target), '.'), call = NULL)
  begin_texture_mode_(target)
}

#' End Texture Mode
#'
#' End drawing to render texture.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndTextureMode(void);
#' ```
#'
#' @eval .family_seealso("end_texture_mode")
#'
#' @examplesIf has_display()
#' with_window({
#'   rt <- load_render_texture(200L, 150L)
#'   begin_texture_mode(rt)
#'   clear_background("navy")
#'   draw_circle(100L, 75L, 50.0, "gold")
#'   end_texture_mode()
#'   out <- raylibr_screenshot(function() draw_texture(rt$texture, 0L, 0L, "white"))
#'   unload_render_texture(rt)
#'   out
#' })
#'
#' @export
end_texture_mode <- function() {
  end_texture_mode_()
}

#' Begin Shader Mode
#'
#' Begin custom shader drawing.
#'
#' @param shader A shader.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginShaderMode(Shader shader);
#' ```
#'
#' @eval .family_seealso("begin_shader_mode")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() {
#'       finalColor = fragColor * vec4(1.0, 0.5, 0.5, 1.0);
#'     }
#'   ")
#'   img <- raylibr_screenshot(function() {
#'     begin_shader_mode(shader)
#'     draw_rectangle(50L, 50L, 300L, 200L, "blue")
#'     end_shader_mode()
#'   })
#'   unload_shader(shader)
#'   img
#' })
#'
#' @export
begin_shader_mode <- function(shader) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  begin_shader_mode_(shader)
}

#' End Shader Mode
#'
#' End custom shader drawing (use default shader).
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndShaderMode(void);
#' ```
#'
#' @eval .family_seealso("end_shader_mode")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() {
#'       finalColor = fragColor * vec4(1.0, 0.5, 0.5, 1.0);
#'     }
#'   ")
#'   img <- raylibr_screenshot(function() {
#'     begin_shader_mode(shader)
#'     draw_rectangle(50L, 50L, 300L, 200L, "blue")
#'     end_shader_mode()
#'   })
#'   unload_shader(shader)
#'   img
#' })
#'
#' @export
end_shader_mode <- function() {
  end_shader_mode_()
}

#' Begin Blend Mode
#'
#' Begin blending mode (alpha, additive, multiplied, subtract, custom).
#'
#' @param mode An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginBlendMode(int mode);
#' ```
#'
#' @eval .family_seealso("begin_blend_mode")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_circle(140L, 200L, 100.0, "red")
#'   begin_blend_mode(1L)   # 1 = BLEND_ADDITIVE
#'   draw_circle(200L, 200L, 100.0, "blue")
#'   end_blend_mode()
#' })
#'
#' @export
begin_blend_mode <- function(mode) {
  if (!is_int(mode)) abort(paste0('`mode` must be an integer, not ', friendly_typeof(mode), '.'), call = NULL)
  begin_blend_mode_(mode)
}

#' End Blend Mode
#'
#' End blending mode (reset to default: alpha blending).
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndBlendMode(void);
#' ```
#'
#' @eval .family_seealso("end_blend_mode")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_circle(140L, 200L, 100.0, "red")
#'   begin_blend_mode(1L)   # 1 = BLEND_ADDITIVE
#'   draw_circle(200L, 200L, 100.0, "blue")
#'   end_blend_mode()
#' })
#'
#' @export
end_blend_mode <- function() {
  end_blend_mode_()
}

#' Begin Scissor Mode
#'
#' Begin scissor mode (define screen area for following drawing).
#'
#' @param x An integer.
#' @param y An integer.
#' @param width An integer.
#' @param height An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void BeginScissorMode(int x, int y, int width, int height);
#' ```
#'
#' @eval .family_seealso("begin_scissor_mode")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_rectangle(0L, 0L, 640L, 480L, "lightgray")
#'   begin_scissor_mode(100L, 100L, 300L, 200L)
#'   draw_rectangle(0L, 0L, 640L, 480L, "skyblue")
#'   end_scissor_mode()
#' })
#'
#' @export
begin_scissor_mode <- function(x, y, width, height) {
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  begin_scissor_mode_(x, y, width, height)
}

#' End Scissor Mode
#'
#' End scissor mode.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void EndScissorMode(void);
#' ```
#'
#' @eval .family_seealso("end_scissor_mode")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_rectangle(0L, 0L, 640L, 480L, "lightgray")
#'   begin_scissor_mode(100L, 100L, 300L, 200L)
#'   draw_rectangle(0L, 0L, 640L, 480L, "skyblue")
#'   end_scissor_mode()
#' })
#'
#' @export
end_scissor_mode <- function() {
  end_scissor_mode_()
}

#' Load Shader
#'
#' Load shader from files and bind default locations.
#'
#' @param vs_file_name A string.
#' @param fs_file_name A string.
#'
#' @return An object of class `shader`: a shader program loaded from `vs_file_name` (vertex) and `fs_file_name` (fragment), with default locations bound; pass an empty string for either to use the built-in default. Free it with [unload_shader()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Shader LoadShader(const char * vsFileName, const char * fsFileName);
#' ```
#'
#' @eval .family_seealso("load_shader")
#'
#' @examplesIf has_display()
#' with_window({
#'   fs_code <- paste(
#'     "#version 330",
#'     "in vec2 fragTexCoord;",
#'     "in vec4 fragColor;",
#'     "out vec4 finalColor;",
#'     "void main() { finalColor = fragColor; }",
#'     sep = "\n"
#'   )
#'   tmp <- tempfile(fileext = ".fs")
#'   writeLines(fs_code, tmp)
#'   shader <- load_shader("", tmp)
#'   is_shader_valid(shader)
#'   unload_shader(shader)
#'   unlink(tmp)
#' })
#'
#' @export
load_shader <- function(vs_file_name = "", fs_file_name) {
  if (!is_const_char_pointer(vs_file_name)) abort(paste0('`vs_file_name` must be a string, not ', friendly_typeof(vs_file_name), '.'), call = NULL)
  if (!is_const_char_pointer(fs_file_name)) abort(paste0('`fs_file_name` must be a string, not ', friendly_typeof(fs_file_name), '.'), call = NULL)
  load_shader_(vs_file_name, fs_file_name)
}

#' Load Shader From Memory
#'
#' Load shader from code strings and bind default locations.
#'
#' @param vs_code A string.
#' @param fs_code A string.
#'
#' @return An object of class `shader`: a shader program compiled from the GLSL vertex shader source `vs_code` and fragment shader source `fs_code`, with default attribute and uniform locations bound. Free it with [unload_shader()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Shader LoadShaderFromMemory(const char * vsCode, const char * fsCode);
#' ```
#'
#' @eval .family_seealso("load_shader_from_memory")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = fragColor; }
#'   ")
#'   is_shader_valid(shader)
#'   unload_shader(shader)
#' })
#'
#' @export
load_shader_from_memory <- function(vs_code, fs_code) {
  if (!is_const_char_pointer(vs_code)) abort(paste0('`vs_code` must be a string, not ', friendly_typeof(vs_code), '.'), call = NULL)
  if (!is_const_char_pointer(fs_code)) abort(paste0('`fs_code` must be a string, not ', friendly_typeof(fs_code), '.'), call = NULL)
  load_shader_from_memory_(vs_code, fs_code)
}

#' Is Shader Valid
#'
#' Check if shader is valid (loaded on GPU).
#'
#' @param shader A shader.
#'
#' @return `TRUE` if `shader` is loaded on the GPU, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsShaderValid(Shader shader);
#' ```
#'
#' @eval .family_seealso("is_shader_valid")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = fragColor; }
#'   ")
#'   is_shader_valid(shader)
#'   unload_shader(shader)
#' })
#'
#' @export
is_shader_valid <- function(shader) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  is_shader_valid_(shader)
}

#' Get Shader Location
#'
#' Get shader uniform location.
#'
#' @param shader A shader.
#' @param uniform_name A string.
#'
#' @return A single integer: the location index of the uniform `uniform_name` in `shader`, or -1 if the uniform is not found.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetShaderLocation(Shader shader, const char * uniformName);
#' ```
#'
#' @eval .family_seealso("get_shader_location")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     uniform float brightness;
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = fragColor * brightness; }
#'   ")
#'   get_shader_location(shader, "brightness")
#'   unload_shader(shader)
#' })
#'
#' @export
get_shader_location <- function(shader, uniform_name) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  if (!is_const_char_pointer(uniform_name)) abort(paste0('`uniform_name` must be a string, not ', friendly_typeof(uniform_name), '.'), call = NULL)
  get_shader_location_(shader, uniform_name)
}

#' Get Shader Location Attrib
#'
#' Get shader attribute location.
#'
#' @param shader A shader.
#' @param attrib_name A string.
#'
#' @return A single integer: the location index of the vertex attribute `attrib_name` in `shader`, or -1 if the attribute is not found.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetShaderLocationAttrib(Shader shader, const char * attribName);
#' ```
#'
#' @eval .family_seealso("get_shader_location_attrib")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = fragColor; }
#'   ")
#'   get_shader_location_attrib(shader, "vertexPosition")
#'   unload_shader(shader)
#' })
#'
#' @export
get_shader_location_attrib <- function(shader, attrib_name) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  if (!is_const_char_pointer(attrib_name)) abort(paste0('`attrib_name` must be a string, not ', friendly_typeof(attrib_name), '.'), call = NULL)
  get_shader_location_attrib_(shader, attrib_name)
}

#' Set Shader Value Matrix
#'
#' Set shader uniform value (matrix 4x4).
#'
#' @param shader A shader.
#' @param loc_index An integer.
#' @param mat A 4x4 numeric matrix.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetShaderValueMatrix(Shader shader, int locIndex, Matrix mat);
#' ```
#'
#' @eval .family_seealso("set_shader_value_matrix")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     uniform mat4 myMatrix;
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = fragColor; }
#'   ")
#'   loc <- get_shader_location(shader, "myMatrix")
#'   set_shader_value_matrix(shader, loc, matrix_identity())
#'   unload_shader(shader)
#' })
#'
#' @export
set_shader_value_matrix <- function(shader, loc_index, mat) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  if (!is_int(loc_index)) abort(paste0('`loc_index` must be an integer, not ', friendly_typeof(loc_index), '.'), call = NULL)
  if (!is_raylib_matrix(mat)) abort(paste0('`mat` must be a 4x4 numeric matrix, not ', friendly_typeof(mat), '.'), call = NULL)
  set_shader_value_matrix_(shader, loc_index, mat)
}

#' Set Shader Value Texture
#'
#' Set shader uniform value and bind the texture (sampler2d).
#'
#' @param shader A shader.
#' @param loc_index An integer.
#' @param texture A texture.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetShaderValueTexture(Shader shader, int locIndex, Texture2D texture);
#' ```
#'
#' @eval .family_seealso("set_shader_value_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     uniform sampler2D myTex;
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = texture(myTex, fragTexCoord) * fragColor; }
#'   ")
#'   tex <- load_texture_from_image(gen_image_color(16L, 16L, "blue"))
#'   loc <- get_shader_location(shader, "myTex")
#'   set_shader_value_texture(shader, loc, tex)
#'   unload_shader(shader)
#'   unload_texture(tex)
#' })
#'
#' @export
set_shader_value_texture <- function(shader, loc_index, texture) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  if (!is_int(loc_index)) abort(paste0('`loc_index` must be an integer, not ', friendly_typeof(loc_index), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  set_shader_value_texture_(shader, loc_index, texture)
}

#' Unload Shader
#'
#' Unload shader from GPU memory (VRAM).
#'
#' @param shader A shader.
#'
#' @return No return value, called for the side effect of freeing the memory used by `shader`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadShader(Shader shader);
#' ```
#'
#' @eval .family_seealso("unload_shader")
#'
#' @examplesIf has_display()
#' with_window({
#'   shader <- load_shader_from_memory("", "
#'     #version 330
#'     in vec2 fragTexCoord;
#'     in vec4 fragColor;
#'     out vec4 finalColor;
#'     void main() { finalColor = fragColor; }
#'   ")
#'   is_shader_valid(shader)
#'   unload_shader(shader)
#' })
#'
#' @export
unload_shader <- function(shader) {
  if (!is_shader(shader)) abort(paste0('`shader` must be a shader, not ', friendly_typeof(shader), '.'), call = NULL)
  unload_shader_(shader)
}

#' Get Screen To World Ray
#'
#' Get a ray trace from screen position (i.e mouse).
#'
#' @param position A numeric vector of length 2.
#' @param camera A camera_3d.
#'
#' @return An object of class `ray` with fields `position` and `direction`: a ray from screen position `position` into the 3D scene, computed with `camera` over the current window dimensions.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Ray GetScreenToWorldRay(Vector2 position, Camera camera);
#' ```
#'
#' @eval .family_seealso("get_screen_to_world_ray")
#'
#' @examples
#' get_screen_to_world_ray(c(100, 100), camera_3d(c(0, 10, 10)))
#'
#' @export
get_screen_to_world_ray <- function(position, camera) {
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_screen_to_world_ray_(position, camera)
}

#' Get Screen To World Ray Ex
#'
#' Get a ray trace from screen position (i.e mouse) in a viewport.
#'
#' @param position A numeric vector of length 2.
#' @param camera A camera_3d.
#' @param width An integer.
#' @param height An integer.
#'
#' @return An object of class `ray` with fields `position` and `direction`: a ray from screen position `position` into the 3D scene, computed with `camera` over a viewport of `width` x `height` pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Ray GetScreenToWorldRayEx(Vector2 position, Camera camera, int width, int height);
#' ```
#'
#' @eval .family_seealso("get_screen_to_world_ray_ex")
#'
#' @examples
#' get_screen_to_world_ray_ex(c(100, 100), camera_3d(c(0, 10, 10)), 800L, 450L)
#'
#' @export
get_screen_to_world_ray_ex <- function(position, camera, width, height) {
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  get_screen_to_world_ray_ex_(position, camera, width, height)
}

#' Get World To Screen
#'
#' Get screen space position for a 3d world space position.
#'
#' @param position A numeric vector of length 3.
#' @param camera A camera_3d.
#'
#' @return A numeric vector of length 2 (x, y): the screen-space position corresponding to the 3D world-space position `position`, using `camera`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetWorldToScreen(Vector3 position, Camera camera);
#' ```
#'
#' @eval .family_seealso("get_world_to_screen")
#'
#' @examples
#' get_world_to_screen(c(0, 5, 0), camera_3d(c(0, 10, 10)))
#'
#' @export
get_world_to_screen <- function(position, camera) {
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_world_to_screen_(position, camera)
}

#' Get World To Screen Ex
#'
#' Get sized screen space position for a 3d world space position.
#'
#' @param position A numeric vector of length 3.
#' @param camera A camera_3d.
#' @param width An integer.
#' @param height An integer.
#'
#' @return A numeric vector of length 2 (x, y): the screen-space position corresponding to the 3D world-space position `position`, using `camera` and a viewport of `width` x `height` pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetWorldToScreenEx(Vector3 position, Camera camera, int width, int height);
#' ```
#'
#' @eval .family_seealso("get_world_to_screen_ex")
#'
#' @examples
#' get_world_to_screen_ex(c(0, 5, 0), camera_3d(c(0, 10, 10)), 800L, 450L)
#'
#' @export
get_world_to_screen_ex <- function(position, camera, width, height) {
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  get_world_to_screen_ex_(position, camera, width, height)
}

#' Get World To Screen 2d
#'
#' Get screen space position for a 2d camera world space position.
#'
#' @param position A numeric vector of length 2.
#' @param camera A camera_2d.
#'
#' @return A numeric vector of length 2 (x, y): the screen-space position corresponding to the 2D camera world-space position `position`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetWorldToScreen2D(Vector2 position, Camera2D camera);
#' ```
#'
#' @eval .family_seealso("get_world_to_screen_2d")
#'
#' @examples
#' get_world_to_screen_2d(c(100, 100), camera_2d(c(400, 300), c(0, 0)))
#'
#' @export
get_world_to_screen_2d <- function(position, camera) {
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_camera_2d(camera)) abort(paste0('`camera` must be a camera_2d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_world_to_screen_2d_(position, camera)
}

#' Get Screen To World 2d
#'
#' Get world space position for a 2d camera screen space position.
#'
#' @param position A numeric vector of length 2.
#' @param camera A camera_2d.
#'
#' @return A numeric vector of length 2 (x, y): the world-space position corresponding to the 2D camera screen-space position `position`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetScreenToWorld2D(Vector2 position, Camera2D camera);
#' ```
#'
#' @eval .family_seealso("get_screen_to_world_2d")
#'
#' @examples
#' get_screen_to_world_2d(c(100, 100), camera_2d(c(400, 300), c(0, 0)))
#'
#' @export
get_screen_to_world_2d <- function(position, camera) {
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_camera_2d(camera)) abort(paste0('`camera` must be a camera_2d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_screen_to_world_2d_(position, camera)
}

#' Get Camera Matrix
#'
#' Get camera transform matrix (view matrix).
#'
#' @param camera A camera_3d.
#'
#' @return A 4 x 4 numeric matrix: the view transform for `camera`, converting world coordinates to eye/camera space.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Matrix GetCameraMatrix(Camera camera);
#' ```
#'
#' @eval .family_seealso("get_camera_matrix")
#'
#' @examples
#' get_camera_matrix(camera_3d(c(0, 10, 10)))
#'
#' @export
get_camera_matrix <- function(camera) {
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_camera_matrix_(camera)
}

#' Get Camera Matrix 2d
#'
#' Get camera 2d transform matrix.
#'
#' @param camera A camera_2d.
#'
#' @return A 4 x 4 numeric matrix: the view transform for `camera`, converting world coordinates to screen coordinates.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Matrix GetCameraMatrix2D(Camera2D camera);
#' ```
#'
#' @eval .family_seealso("get_camera_matrix_2d")
#'
#' @examples
#' get_camera_matrix_2d(camera_2d(c(400, 300), c(0, 0)))
#'
#' @export
get_camera_matrix_2d <- function(camera) {
  if (!is_camera_2d(camera)) abort(paste0('`camera` must be a camera_2d, not ', friendly_typeof(camera), '.'), call = NULL)
  get_camera_matrix_2d_(camera)
}

#' Set Target Fps
#'
#' Set target FPS (maximum).
#'
#' @param fps An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetTargetFPS(int fps);
#' ```
#'
#' @eval .family_seealso("set_target_fps")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_target_fps(30L)
#' })
#'
#' @export
set_target_fps <- function(fps = 60L) {
  if (!is_int(fps)) abort(paste0('`fps` must be an integer, not ', friendly_typeof(fps), '.'), call = NULL)
  set_target_fps_(fps)
}

#' Get Frame Time
#'
#' Get time in seconds for last frame drawn (delta time).
#'
#'
#' @return A single number: the duration of the last rendered frame in seconds (delta time); useful for frame-rate-independent movement.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetFrameTime(void);
#' ```
#'
#' @eval .family_seealso("get_frame_time")
#'
#' @examples
#' get_frame_time()
#'
#' @export
get_frame_time <- function() {
  get_frame_time_()
}

#' Get Time
#'
#' Get elapsed time in seconds since InitWindow().
#'
#'
#' @return A single number: the elapsed time in seconds since [init_window()] was called.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' double GetTime(void);
#' ```
#'
#' @eval .family_seealso("get_time")
#'
#' @examplesIf has_display()
#' with_window({
#'   t <- get_time()
#'   t >= 0
#' })
#'
#' @export
get_time <- function() {
  get_time_()
}

#' Get Fps
#'
#' Get current FPS.
#'
#'
#' @return A single integer: the number of frames rendered in the last second (frames per second).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetFPS(void);
#' ```
#'
#' @eval .family_seealso("get_fps")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_target_fps(30L)
#'   # The frame rate is averaged over the last frames
#'   for (i in 1:30) {
#'     begin_drawing()
#'     end_drawing()
#'   }
#'   get_fps()
#' })
#'
#' @export
get_fps <- function() {
  get_fps_()
}

#' Swap Screen Buffer
#'
#' Swap back buffer with front buffer (screen drawing).
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SwapScreenBuffer(void);
#' ```
#'
#' @eval .family_seealso("swap_screen_buffer")
#'
#' @examplesIf has_display()
#' with_window({
#'   swap_screen_buffer()
#' })
#'
#' @export
swap_screen_buffer <- function() {
  swap_screen_buffer_()
}

#' Poll Input Events
#'
#' Register all input events.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PollInputEvents(void);
#' ```
#'
#' @eval .family_seealso("poll_input_events")
#'
#' @examplesIf has_display()
#' with_window({
#'   poll_input_events()
#' })
#'
#' @export
poll_input_events <- function() {
  poll_input_events_()
}

#' Wait Time
#'
#' Wait for some time (halt program execution).
#'
#' @param seconds A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void WaitTime(double seconds);
#' ```
#'
#' @eval .family_seealso("wait_time")
#'
#' @examplesIf has_display()
#' with_window({
#'   wait_time(0.01)
#' })
#'
#' @export
wait_time <- function(seconds) {
  if (!is_float(seconds)) abort(paste0('`seconds` must be a number, not ', friendly_typeof(seconds), '.'), call = NULL)
  wait_time_(seconds)
}

#' Set Random Seed
#'
#' Set the seed for the random number generator.
#'
#' @param seed A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetRandomSeed(unsigned int seed);
#' ```
#'
#' @eval .family_seealso("set_random_seed")
#'
#' @examples
#' set_random_seed(42L)
#'
#' @export
set_random_seed <- function(seed) {
  if (!is_unsigned_int(seed)) abort(paste0('`seed` must be a non-negative integer, not ', friendly_typeof(seed), '.'), call = NULL)
  set_random_seed_(seed)
}

#' Get Random Value
#'
#' Get a random value between min and max (both included).
#'
#' @param min An integer.
#' @param max An integer.
#'
#' @return A single integer: a pseudo-random integer in the range \[`min`, `max`\] (both inclusive).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetRandomValue(int min, int max);
#' ```
#'
#' @eval .family_seealso("get_random_value")
#'
#' @examples
#' get_random_value(0L, 0L)
#'
#' @export
get_random_value <- function(min, max) {
  if (!is_int(min)) abort(paste0('`min` must be an integer, not ', friendly_typeof(min), '.'), call = NULL)
  if (!is_int(max)) abort(paste0('`max` must be an integer, not ', friendly_typeof(max), '.'), call = NULL)
  get_random_value_(min, max)
}

#' Take Screenshot
#'
#' Takes a screenshot of current screen (filename extension defines format).
#'
#' @param file_name A string.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void TakeScreenshot(const char * fileName);
#' ```
#'
#' @eval .family_seealso("take_screenshot")
#'
#' @examplesIf has_display()
#' shot_dir <- file.path(tempdir(), "rl_screenshot")
#' dir.create(shot_dir, showWarnings = FALSE)
#' old <- setwd(shot_dir)
#' with_window({
#'   take_screenshot("screen.png")
#' })
#' setwd(old)
#' unlink(shot_dir, recursive = TRUE)
#'
#' @export
take_screenshot <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  take_screenshot_(file_name)
}

#' Set Config Flags
#'
#' Set init configuration flags (view FLAGS).
#'
#' @param flags A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetConfigFlags(unsigned int flags);
#' ```
#'
#' @eval .family_seealso("set_config_flags")
#'
#' @examplesIf has_display()
#' set_config_flags(flag$window_hidden)
#' init_window(640L, 480L, "raylibr")
#' is_window_hidden()
#' close_window()
#'
#' @export
set_config_flags <- function(flags) {
  if (!is_unsigned_int(flags)) abort(paste0('`flags` must be a non-negative integer, not ', friendly_typeof(flags), '.'), call = NULL)
  set_config_flags_(flags)
}

#' Open Url
#'
#' Open URL with default system browser (if available).
#'
#' @param url A string.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void OpenURL(const char * url);
#' ```
#'
#' @eval .family_seealso("open_url")
#'
#' @examplesIf interactive() && has_display()
#' open_url("https://www.raylib.com")
#'
#' @export
open_url <- function(url) {
  if (!is_const_char_pointer(url)) abort(paste0('`url` must be a string, not ', friendly_typeof(url), '.'), call = NULL)
  open_url_(url)
}

#' Set Trace Log Level
#'
#' Set the current threshold (minimum) log level.
#'
#' @param log_level An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetTraceLogLevel(int logLevel);
#' ```
#'
#' @eval .family_seealso("set_trace_log_level")
#'
#' @examples
#' set_trace_log_level(log_level$warning)
#' set_trace_log_level(log_level$info)
#'
#' @export
set_trace_log_level <- function(log_level) {
  if (!is_int(log_level)) abort(paste0('`log_level` must be an integer, not ', friendly_typeof(log_level), '.'), call = NULL)
  set_trace_log_level_(log_level)
}

#' Load File Text
#'
#' Load text data from file (read), returns a '\0' terminated string.
#'
#' @param file_name A string.
#'
#' @return A single string: the entire text content of `file_name`, or an empty string if the file could not be read.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * LoadFileText(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_file_text")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello raylib", f)
#' load_file_text(f)
#' unlink(f)
#'
#' @export
load_file_text <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_file_text_(file_name)
}

#' Save File Text
#'
#' Save text data to file (write), string must be '\0' terminated, returns true on success.
#'
#' @param file_name A string.
#' @param text A string.
#'
#' @return `TRUE` if `text` was written successfully to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool SaveFileText(const char * fileName, const char * text);
#' ```
#'
#' @eval .family_seealso("save_file_text")
#'
#' @examples
#' f <- tempfile()
#' save_file_text(f, "hello raylib")
#' readLines(f)
#' unlink(f)
#'
#' @export
save_file_text <- function(file_name, text) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  save_file_text_(file_name, text)
}

#' File Rename
#'
#' Rename file (if exists), returns 0 on success.
#'
#' @param file_name A string.
#' @param file_rename A string.
#'
#' @return A single integer: 0 on success, -1 if the file does not exist, or the value returned by the system rename() call on failure.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int FileRename(const char * fileName, const char * fileRename);
#' ```
#'
#' @eval .family_seealso("file_rename")
#'
#' @examples
#' old <- tempfile()
#' new <- paste0(old, "_renamed")
#' writeLines("hello", old)
#' file_rename(old, new)
#' c(file_exists(old), file_exists(new))
#' unlink(new)
#'
#' @export
file_rename <- function(file_name, file_rename) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_const_char_pointer(file_rename)) abort(paste0('`file_rename` must be a string, not ', friendly_typeof(file_rename), '.'), call = NULL)
  file_rename_(file_name, file_rename)
}

#' File Remove
#'
#' Remove file (if exists), returns 0 on success.
#'
#' @param file_name A string.
#'
#' @return A single integer: 0 on success, -1 if the file does not exist, or the value returned by the system remove() call on failure.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int FileRemove(const char * fileName);
#' ```
#'
#' @eval .family_seealso("file_remove")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello", f)
#' file_exists(f)
#' file_remove(f)
#' file_exists(f)
#'
#' @export
file_remove <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  file_remove_(file_name)
}

#' File Copy
#'
#' Copy file from one path to another, dstPath created if it doesn't exist, returns 0 on success.
#'
#' @param src_path A string.
#' @param dst_path A string.
#'
#' @return A single integer: 0 on success, or -1 if `src_path` could not be read or `dst_path` could not be written.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int FileCopy(const char * srcPath, const char * dstPath);
#' ```
#'
#' @eval .family_seealso("file_copy")
#'
#' @examples
#' src <- tempfile()
#' dst <- tempfile()
#' writeLines("hello", src)
#' file_copy(src, dst)
#' file_exists(dst)
#' unlink(c(src, dst))
#'
#' @export
file_copy <- function(src_path, dst_path) {
  if (!is_const_char_pointer(src_path)) abort(paste0('`src_path` must be a string, not ', friendly_typeof(src_path), '.'), call = NULL)
  if (!is_const_char_pointer(dst_path)) abort(paste0('`dst_path` must be a string, not ', friendly_typeof(dst_path), '.'), call = NULL)
  file_copy_(src_path, dst_path)
}

#' File Move
#'
#' Move file from one directory to another, dstPath created if it doesn't exist, returns 0 on success.
#'
#' @param src_path A string.
#' @param dst_path A string.
#'
#' @return A single integer: 0 on success, -1 if `src_path` does not exist or could not be copied to `dst_path`, or the non-zero value of the system `remove()` call if the source file could not be removed after copying.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int FileMove(const char * srcPath, const char * dstPath);
#' ```
#'
#' @eval .family_seealso("file_move")
#'
#' @examples
#' src <- tempfile()
#' dst <- tempfile()
#' writeLines("hello", src)
#' file_move(src, dst)
#' c(file_exists(src), file_exists(dst))
#' unlink(dst)
#'
#' @export
file_move <- function(src_path, dst_path) {
  if (!is_const_char_pointer(src_path)) abort(paste0('`src_path` must be a string, not ', friendly_typeof(src_path), '.'), call = NULL)
  if (!is_const_char_pointer(dst_path)) abort(paste0('`dst_path` must be a string, not ', friendly_typeof(dst_path), '.'), call = NULL)
  file_move_(src_path, dst_path)
}

#' File Text Replace
#'
#' Replace text in an existing file, returns 0 on success.
#'
#' @param file_name A string.
#' @param search A string.
#' @param replacement A string.
#'
#' @return A single integer: 0 on success (text replaced and file saved), or a non-zero value on failure.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int FileTextReplace(const char * fileName, const char * search, const char * replacement);
#' ```
#'
#' @eval .family_seealso("file_text_replace")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello world", f)
#' file_text_replace(f, "world", "raylib")
#' readLines(f)
#' unlink(f)
#'
#' @export
file_text_replace <- function(file_name, search, replacement) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_const_char_pointer(search)) abort(paste0('`search` must be a string, not ', friendly_typeof(search), '.'), call = NULL)
  if (!is_const_char_pointer(replacement)) abort(paste0('`replacement` must be a string, not ', friendly_typeof(replacement), '.'), call = NULL)
  file_text_replace_(file_name, search, replacement)
}

#' File Text Find Index
#'
#' Find text in existing file, returns -1 if index not found or index otherwise.
#'
#' @param file_name A string.
#' @param search A string.
#'
#' @return A single integer: the byte offset of the first occurrence of `search` in the file at `file_name`, or -1 if not found or the file does not exist.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int FileTextFindIndex(const char * fileName, const char * search);
#' ```
#'
#' @eval .family_seealso("file_text_find_index")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello world", f)
#' file_text_find_index(f, "world")
#' file_text_find_index(f, "xyz")
#' unlink(f)
#'
#' @export
file_text_find_index <- function(file_name, search) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_const_char_pointer(search)) abort(paste0('`search` must be a string, not ', friendly_typeof(search), '.'), call = NULL)
  file_text_find_index_(file_name, search)
}

#' File Exists
#'
#' Check if file exists.
#'
#' @param file_name A string.
#'
#' @return `TRUE` if a file exists at `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool FileExists(const char * fileName);
#' ```
#'
#' @eval .family_seealso("file_exists")
#'
#' @examples
#' f <- tempfile()
#' writeLines("test", f)
#' file_exists(f)
#' file_exists(paste0(f, "_no_such"))
#' unlink(f)
#'
#' @export
file_exists <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  file_exists_(file_name)
}

#' Directory Exists
#'
#' Check if directory path exists.
#'
#' @param dir_path A string.
#'
#' @return `TRUE` if a directory exists at `dir_path`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool DirectoryExists(const char * dirPath);
#' ```
#'
#' @eval .family_seealso("directory_exists")
#'
#' @examples
#' directory_exists(tempdir())
#' directory_exists(file.path(tempdir(), "no_such_dir_xyz"))
#'
#' @export
directory_exists <- function(dir_path) {
  if (!is_const_char_pointer(dir_path)) abort(paste0('`dir_path` must be a string, not ', friendly_typeof(dir_path), '.'), call = NULL)
  directory_exists_(dir_path)
}

#' Is File Extension
#'
#' Check file extension (recommended include point: .png, .wav).
#'
#' @param file_name A string.
#' @param ext A string.
#'
#' @return `TRUE` if `file_name` has the extension `ext` (case-insensitive; `ext` may include a leading dot), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsFileExtension(const char * fileName, const char * ext);
#' ```
#'
#' @eval .family_seealso("is_file_extension")
#'
#' @examples
#' is_file_extension("image.png", ".png")
#' is_file_extension("image.png", ".jpg")
#' is_file_extension("archive.tar.gz", ".gz")
#'
#' @export
is_file_extension <- function(file_name, ext) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_const_char_pointer(ext)) abort(paste0('`ext` must be a string, not ', friendly_typeof(ext), '.'), call = NULL)
  is_file_extension_(file_name, ext)
}

#' Is File Hidden
#'
#' Check if file path (file or directory) is hidden by OS.
#'
#' @param file_path A string.
#'
#' @return `TRUE` if the file is hidden, otherwise `FALSE`. On Windows, this is a file with the hidden attribute; elsewhere, one whose name starts with a dot. There, the file doesn't have to exist.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsFileHidden(const char * filePath);
#' ```
#'
#' @eval .family_seealso("is_file_hidden")
#'
#' @examples
#' f <- file.path(tempdir(), "visible.txt")
#' writeLines("hello", f)
#' is_file_hidden(f)
#' unlink(f)
#'
#' @export
is_file_hidden <- function(file_path) {
  if (!is_const_char_pointer(file_path)) abort(paste0('`file_path` must be a string, not ', friendly_typeof(file_path), '.'), call = NULL)
  is_file_hidden_(file_path)
}

#' Get File Length
#'
#' Get file length in bytes (NOTE: GetFileSize() conflicts with windows.h).
#'
#' @param file_name A string.
#'
#' @return A single integer: the size of `file_name` in bytes.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetFileLength(const char * fileName);
#' ```
#'
#' @eval .family_seealso("get_file_length")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello", f)
#' get_file_length(f)
#' unlink(f)
#'
#' @export
get_file_length <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  get_file_length_(file_name)
}

#' Get File Mod Time
#'
#' Get file modification time (last write time).
#'
#' @param file_name A string.
#'
#' @return A single integer: the last-modification time of `file_name` as a Unix timestamp (seconds since 1970-01-01 UTC), or 0 if the file does not exist.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' long GetFileModTime(const char * fileName);
#' ```
#'
#' @eval .family_seealso("get_file_mod_time")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello", f)
#' t <- get_file_mod_time(f)
#' t > 0L
#' unlink(f)
#'
#' @export
get_file_mod_time <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  get_file_mod_time_(file_name)
}

#' Get File Extension
#'
#' Get pointer to extension for a filename string (includes dot: '.png').
#'
#' @param file_name A string.
#'
#' @return A single string: the extension of `file_name` including the leading dot (e.g. ".png"), or an empty string if there is no extension.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetFileExtension(const char * fileName);
#' ```
#'
#' @eval .family_seealso("get_file_extension")
#'
#' @examples
#' get_file_extension("image.png")
#' get_file_extension("archive.tar.gz")
#' get_file_extension("no_extension")
#'
#' @export
get_file_extension <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  get_file_extension_(file_name)
}

#' Get File Name
#'
#' Get pointer to filename for a path string.
#'
#' @param file_path A string.
#'
#' @return A single string: the filename component of `file_path`, including the extension (uses a static string; value is overwritten by the next call).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetFileName(const char * filePath);
#' ```
#'
#' @eval .family_seealso("get_file_name")
#'
#' @examples
#' get_file_name("/path/to/image.png")
#' get_file_name("archive.tar.gz")
#'
#' @export
get_file_name <- function(file_path) {
  if (!is_const_char_pointer(file_path)) abort(paste0('`file_path` must be a string, not ', friendly_typeof(file_path), '.'), call = NULL)
  get_file_name_(file_path)
}

#' Get File Name Without Ext
#'
#' Get filename string without extension (uses static string).
#'
#' @param file_path A string.
#'
#' @return A single string: the filename component of `file_path` without its extension (uses a static string; value is overwritten by the next call).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetFileNameWithoutExt(const char * filePath);
#' ```
#'
#' @eval .family_seealso("get_file_name_without_ext")
#'
#' @examples
#' get_file_name_without_ext("/path/to/image.png")
#' get_file_name_without_ext("archive.tar.gz")
#'
#' @export
get_file_name_without_ext <- function(file_path) {
  if (!is_const_char_pointer(file_path)) abort(paste0('`file_path` must be a string, not ', friendly_typeof(file_path), '.'), call = NULL)
  get_file_name_without_ext_(file_path)
}

#' Get Directory Path
#'
#' Get full path for a provided fileName with path (uses static string).
#'
#' @param file_path A string.
#'
#' @return A single string: the directory component of `file_path` (uses a static string; value is overwritten by the next call).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetDirectoryPath(const char * filePath);
#' ```
#'
#' @eval .family_seealso("get_directory_path")
#'
#' @examples
#' get_directory_path("/usr/local/bin/Rscript")
#' get_directory_path(tempfile("test.txt"))
#'
#' @export
get_directory_path <- function(file_path) {
  if (!is_const_char_pointer(file_path)) abort(paste0('`file_path` must be a string, not ', friendly_typeof(file_path), '.'), call = NULL)
  get_directory_path_(file_path)
}

#' Get Prev Directory Path
#'
#' Get previous directory path for a provided path (uses static string).
#'
#' @param dir_path A string.
#'
#' @return A single string: the parent directory of `dir_path` (uses a static string; value is overwritten by the next call).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetPrevDirectoryPath(const char * dirPath);
#' ```
#'
#' @eval .family_seealso("get_prev_directory_path")
#'
#' @examples
#' get_prev_directory_path("/usr/local/bin")
#'
#' @export
get_prev_directory_path <- function(dir_path) {
  if (!is_const_char_pointer(dir_path)) abort(paste0('`dir_path` must be a string, not ', friendly_typeof(dir_path), '.'), call = NULL)
  get_prev_directory_path_(dir_path)
}

#' Get Working Directory
#'
#' Get current working directory (uses static string).
#'
#'
#' @return A single string: the current working directory path (uses a static string; value is overwritten by the next call).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetWorkingDirectory(void);
#' ```
#'
#' @eval .family_seealso("get_working_directory")
#'
#' @examples
#' get_working_directory()
#'
#' @export
get_working_directory <- function() {
  get_working_directory_()
}

#' Get Application Directory
#'
#' Get the directory of the running application (uses static string).
#'
#'
#' @return A single string: the directory path of the running application executable (uses a static string).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetApplicationDirectory(void);
#' ```
#'
#' @eval .family_seealso("get_application_directory")
#'
#' @examples
#' get_application_directory()
#'
#' @export
get_application_directory <- function() {
  get_application_directory_()
}

#' Make Directory
#'
#' Create directories (including full path requested), returns 0 on success.
#'
#' @param dir_path A string.
#'
#' @return A single integer: 0 if the directory (and any needed parent directories) was created successfully, or a non-zero value on failure.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int MakeDirectory(const char * dirPath);
#' ```
#'
#' @eval .family_seealso("make_directory")
#'
#' @examples
#' d <- file.path(tempdir(), "my_new_dir")
#' make_directory(d)
#' directory_exists(d)
#' unlink(d, recursive = TRUE)
#'
#' @export
make_directory <- function(dir_path) {
  if (!is_const_char_pointer(dir_path)) abort(paste0('`dir_path` must be a string, not ', friendly_typeof(dir_path), '.'), call = NULL)
  make_directory_(dir_path)
}

#' Change Directory
#'
#' Change working directory.
#'
#' @param dir_path A string.
#'
#' @return `TRUE` if the working directory was changed to `dir_path`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int ChangeDirectory(const char * dirPath);
#' ```
#'
#' @eval .family_seealso("change_directory")
#'
#' @examples
#' old <- getwd()
#' change_directory(tempdir())
#' getwd()
#' change_directory(old)
#'
#' @export
change_directory <- function(dir_path) {
  if (!is_const_char_pointer(dir_path)) abort(paste0('`dir_path` must be a string, not ', friendly_typeof(dir_path), '.'), call = NULL)
  change_directory_(dir_path)
}

#' Is Path File
#'
#' Check if provided path points to a file.
#'
#' @param path A string.
#'
#' @return `TRUE` if `path` refers to a file, `FALSE` if it refers to a directory or does not exist.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsPathFile(const char * path);
#' ```
#'
#' @eval .family_seealso("is_path_file")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello", f)
#' is_path_file(f)
#' is_path_file(tempdir())
#' unlink(f)
#'
#' @export
is_path_file <- function(path) {
  if (!is_const_char_pointer(path)) abort(paste0('`path` must be a string, not ', friendly_typeof(path), '.'), call = NULL)
  is_path_file_(path)
}

#' Is Path Directory
#'
#' Check if provided path points to a directory.
#'
#' @param path A string.
#'
#' @return `TRUE` if `path` is not a regular file, otherwise `FALSE`. Raylib doesn't check that the path exists, so this is also `TRUE` for a path that doesn't; use [directory_exists()] to check for an existing directory.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsPathDirectory(const char * path);
#' ```
#'
#' @eval .family_seealso("is_path_directory")
#'
#' @examples
#' f <- tempfile()
#' writeLines("hello", f)
#' is_path_directory(f)
#' is_path_directory(tempdir())
#' unlink(f)
#'
#' @export
is_path_directory <- function(path) {
  if (!is_const_char_pointer(path)) abort(paste0('`path` must be a string, not ', friendly_typeof(path), '.'), call = NULL)
  is_path_directory_(path)
}

#' Is Path Absolute
#'
#' Check if provided path is an absolute path.
#'
#' @param path A string.
#'
#' @return `TRUE` if `path` is an absolute path, otherwise `FALSE`. The path doesn't have to exist.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsPathAbsolute(const char * path);
#' ```
#'
#' @eval .family_seealso("is_path_absolute")
#'
#' @examples
#' is_path_absolute(tempdir())
#' is_path_absolute("data/file.csv")
#'
#' @export
is_path_absolute <- function(path) {
  if (!is_const_char_pointer(path)) abort(paste0('`path` must be a string, not ', friendly_typeof(path), '.'), call = NULL)
  is_path_absolute_(path)
}

#' Is File Name Valid
#'
#' Check if fileName is valid for the platform/OS.
#'
#' @param file_name A string.
#'
#' @return `TRUE` if `file_name` is a valid filename for the current platform/OS, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsFileNameValid(const char * fileName);
#' ```
#'
#' @eval .family_seealso("is_file_name_valid")
#'
#' @examples
#' is_file_name_valid("image.png")
#' is_file_name_valid("my file.txt")
#'
#' @export
is_file_name_valid <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  is_file_name_valid_(file_name)
}

#' Is File Dropped
#'
#' Check if file has been dropped into window.
#'
#'
#' @return `TRUE` if one or more files were dropped onto the window this frame, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsFileDropped(void);
#' ```
#'
#' @eval .family_seealso("is_file_dropped")
#'
#' @examplesIf has_display()
#' with_window({
#'   is_file_dropped()
#' })
#'
#' @export
is_file_dropped <- function() {
  is_file_dropped_()
}

#' Get Directory File Count
#'
#' Get the file count in a directory.
#'
#' @param dir_path A string.
#'
#' @return A single integer: the number of files in the directory at `dir_path`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' unsigned int GetDirectoryFileCount(const char * dirPath);
#' ```
#'
#' @eval .family_seealso("get_directory_file_count")
#'
#' @examples
#' d <- file.path(tempdir(), "count_test")
#' dir.create(d)
#' writeLines("a", file.path(d, "file1.txt"))
#' writeLines("b", file.path(d, "file2.txt"))
#' get_directory_file_count(d)
#' unlink(d, recursive = TRUE)
#'
#' @export
get_directory_file_count <- function(dir_path) {
  if (!is_const_char_pointer(dir_path)) abort(paste0('`dir_path` must be a string, not ', friendly_typeof(dir_path), '.'), call = NULL)
  get_directory_file_count_(dir_path)
}

#' Get Directory File Count Ex
#'
#' Get the file count in a directory with extension filtering and recursive directory scan. Use 'DIR' in the filter string to include directories in the result.
#'
#' @param base_path A string.
#' @param filter A string.
#' @param scan_subdirs A logical.
#'
#' @return A single integer: the number of files in `base_path` matching `filter` (use 'DIR' in `filter` to include subdirectories), optionally recursing into subdirectories if `scan_subdirs` is `TRUE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' unsigned int GetDirectoryFileCountEx(const char * basePath, const char * filter, bool scanSubdirs);
#' ```
#'
#' @eval .family_seealso("get_directory_file_count_ex")
#'
#' @examples
#' d <- file.path(tempdir(), "count_ex_test")
#' dir.create(d)
#' writeLines("a", file.path(d, "file1.txt"))
#' writeLines("b", file.path(d, "file2.R"))
#' get_directory_file_count_ex(d, ".txt", FALSE)
#' unlink(d, recursive = TRUE)
#'
#' @export
get_directory_file_count_ex <- function(base_path, filter, scan_subdirs) {
  if (!is_const_char_pointer(base_path)) abort(paste0('`base_path` must be a string, not ', friendly_typeof(base_path), '.'), call = NULL)
  if (!is_const_char_pointer(filter)) abort(paste0('`filter` must be a string, not ', friendly_typeof(filter), '.'), call = NULL)
  if (!is_bool(scan_subdirs)) abort(paste0('`scan_subdirs` must be a logical, not ', friendly_typeof(scan_subdirs), '.'), call = NULL)
  get_directory_file_count_ex_(base_path, filter, scan_subdirs)
}

#' Is Key Pressed
#'
#' Check if key has been pressed once.
#'
#' @param key An integer.
#'
#' @return `TRUE` if `key` was pressed this frame (transition from up to down), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsKeyPressed(int key);
#' ```
#'
#' @eval .family_seealso("is_key_pressed")
#'
#' @examples
#' is_key_pressed(0L)
#'
#' @export
is_key_pressed <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  is_key_pressed_(key)
}

#' Is Key Pressed Repeat
#'
#' Check if key has been pressed again.
#'
#' @param key An integer.
#'
#' @return `TRUE` if `key` was pressed or is being held long enough to auto-repeat this frame, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsKeyPressedRepeat(int key);
#' ```
#'
#' @eval .family_seealso("is_key_pressed_repeat")
#'
#' @examples
#' is_key_pressed_repeat(0L)
#'
#' @export
is_key_pressed_repeat <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  is_key_pressed_repeat_(key)
}

#' Is Key Down
#'
#' Check if key is being pressed.
#'
#' @param key An integer.
#'
#' @return `TRUE` if `key` is currently held down, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsKeyDown(int key);
#' ```
#'
#' @eval .family_seealso("is_key_down")
#'
#' @examples
#' is_key_down(0L)
#'
#' @export
is_key_down <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  is_key_down_(key)
}

#' Is Key Released
#'
#' Check if key has been released once.
#'
#' @param key An integer.
#'
#' @return `TRUE` if `key` was released this frame (transition from down to up), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsKeyReleased(int key);
#' ```
#'
#' @eval .family_seealso("is_key_released")
#'
#' @examples
#' is_key_released(0L)
#'
#' @export
is_key_released <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  is_key_released_(key)
}

#' Is Key Up
#'
#' Check if key is NOT being pressed.
#'
#' @param key An integer.
#'
#' @return `TRUE` if `key` is not currently being pressed, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsKeyUp(int key);
#' ```
#'
#' @eval .family_seealso("is_key_up")
#'
#' @examples
#' is_key_up(0L)
#'
#' @export
is_key_up <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  is_key_up_(key)
}

#' Get Key Pressed
#'
#' Get key pressed (keycode), call it multiple times for keys queued, returns 0 when the queue is empty.
#'
#'
#' @return A single integer: the keycode of the next key in the pressed-key queue, or 0 if the queue is empty. Call repeatedly to drain the queue.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetKeyPressed(void);
#' ```
#'
#' @eval .family_seealso("get_key_pressed")
#'
#' @examples
#' get_key_pressed()
#'
#' @export
get_key_pressed <- function() {
  get_key_pressed_()
}

#' Get Char Pressed
#'
#' Get char pressed (unicode), call it multiple times for chars queued, returns 0 when the queue is empty.
#'
#'
#' @return A single integer: the Unicode codepoint of the next character in the pressed-character queue, or 0 if the queue is empty. Call repeatedly to drain the queue.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetCharPressed(void);
#' ```
#'
#' @eval .family_seealso("get_char_pressed")
#'
#' @examples
#' get_char_pressed()
#'
#' @export
get_char_pressed <- function() {
  get_char_pressed_()
}

#' Get Key Name
#'
#' Get name of a QWERTY key on the current keyboard layout (eg returns string 'q' for KEY_A on an AZERTY keyboard).
#'
#' @param key An integer.
#'
#' @return A single string: the name of `key` on the current keyboard layout (e.g. "q" for `key$a` on an AZERTY keyboard), or `NULL` for keys without a printable character, such as Enter.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetKeyName(int key);
#' ```
#'
#' @eval .family_seealso("get_key_name")
#'
#' @examplesIf has_display()
#' with_window({
#'   # The name depends on the keyboard layout
#'   print(get_key_name(key$a))
#'   print(get_key_name(key$slash))
#'   # Keys without a printable character have no name
#'   get_key_name(key$enter)
#' })
#'
#' @export
get_key_name <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  get_key_name_(key)
}

#' Set Exit Key
#'
#' Set a custom key to exit program (default is ESC).
#'
#' @param key An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetExitKey(int key);
#' ```
#'
#' @eval .family_seealso("set_exit_key")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_exit_key(key$q)
#'   set_exit_key(key$escape)
#' })
#'
#' @export
set_exit_key <- function(key) {
  if (!is_int(key)) abort(paste0('`key` must be an integer, not ', friendly_typeof(key), '.'), call = NULL)
  set_exit_key_(key)
}

#' Is Gamepad Available
#'
#' Check if gamepad is available.
#'
#' @param gamepad An integer.
#'
#' @return `TRUE` if `gamepad` is currently connected and available, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsGamepadAvailable(int gamepad);
#' ```
#'
#' @eval .family_seealso("is_gamepad_available")
#'
#' @examples
#' is_gamepad_available(0L)
#'
#' @export
is_gamepad_available <- function(gamepad) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  is_gamepad_available_(gamepad)
}

#' Get Gamepad Name
#'
#' Get gamepad internal name id.
#'
#' @param gamepad An integer.
#'
#' @return A single string: the internal name of `gamepad` as reported by the driver, or an empty string if the gamepad is not available.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * GetGamepadName(int gamepad);
#' ```
#'
#' @eval .family_seealso("get_gamepad_name")
#'
#' @examples
#' get_gamepad_name(0L)
#'
#' @export
get_gamepad_name <- function(gamepad) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  get_gamepad_name_(gamepad)
}

#' Is Gamepad Button Pressed
#'
#' Check if gamepad button has been pressed once.
#'
#' @param gamepad An integer.
#' @param button An integer.
#'
#' @return `TRUE` if `button` on `gamepad` was pressed this frame (transition from up to down), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsGamepadButtonPressed(int gamepad, int button);
#' ```
#'
#' @eval .family_seealso("is_gamepad_button_pressed")
#'
#' @examples
#' is_gamepad_button_pressed(0L, 0L)
#'
#' @export
is_gamepad_button_pressed <- function(gamepad, button) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_gamepad_button_pressed_(gamepad, button)
}

#' Is Gamepad Button Down
#'
#' Check if gamepad button is being pressed.
#'
#' @param gamepad An integer.
#' @param button An integer.
#'
#' @return `TRUE` if `button` on `gamepad` is currently held down, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsGamepadButtonDown(int gamepad, int button);
#' ```
#'
#' @eval .family_seealso("is_gamepad_button_down")
#'
#' @examples
#' is_gamepad_button_down(0L, 0L)
#'
#' @export
is_gamepad_button_down <- function(gamepad, button) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_gamepad_button_down_(gamepad, button)
}

#' Is Gamepad Button Released
#'
#' Check if gamepad button has been released once.
#'
#' @param gamepad An integer.
#' @param button An integer.
#'
#' @return `TRUE` if `button` on `gamepad` was released this frame (transition from down to up), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsGamepadButtonReleased(int gamepad, int button);
#' ```
#'
#' @eval .family_seealso("is_gamepad_button_released")
#'
#' @examples
#' is_gamepad_button_released(0L, 0L)
#'
#' @export
is_gamepad_button_released <- function(gamepad, button) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_gamepad_button_released_(gamepad, button)
}

#' Is Gamepad Button Up
#'
#' Check if gamepad button is NOT being pressed.
#'
#' @param gamepad An integer.
#' @param button An integer.
#'
#' @return `TRUE` if `button` on `gamepad` is not being pressed, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsGamepadButtonUp(int gamepad, int button);
#' ```
#'
#' @eval .family_seealso("is_gamepad_button_up")
#'
#' @examples
#' is_gamepad_button_up(0L, 0L)
#'
#' @export
is_gamepad_button_up <- function(gamepad, button) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_gamepad_button_up_(gamepad, button)
}

#' Get Gamepad Button Pressed
#'
#' Get the last gamepad button pressed.
#'
#'
#' @return A single integer: the keycode of the last gamepad button pressed this frame, or 0 (`GAMEPAD_BUTTON_UNKNOWN`) if no button was pressed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetGamepadButtonPressed(void);
#' ```
#'
#' @eval .family_seealso("get_gamepad_button_pressed")
#'
#' @examples
#' get_gamepad_button_pressed()
#'
#' @export
get_gamepad_button_pressed <- function() {
  get_gamepad_button_pressed_()
}

#' Get Gamepad Axis Count
#'
#' Get axis count for a gamepad.
#'
#' @param gamepad An integer.
#'
#' @return A single integer: the number of axes available on `gamepad`, or 0 if the gamepad is not available.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetGamepadAxisCount(int gamepad);
#' ```
#'
#' @eval .family_seealso("get_gamepad_axis_count")
#'
#' @examples
#' get_gamepad_axis_count(0L)
#'
#' @export
get_gamepad_axis_count <- function(gamepad) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  get_gamepad_axis_count_(gamepad)
}

#' Get Gamepad Axis Movement
#'
#' Get movement value for a gamepad axis.
#'
#' @param gamepad An integer.
#' @param axis An integer.
#'
#' @return A single number: the current position of `axis` on `gamepad`, in the range -1.0 (fully negative) to 1.0 (fully positive).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetGamepadAxisMovement(int gamepad, int axis);
#' ```
#'
#' @eval .family_seealso("get_gamepad_axis_movement")
#'
#' @examples
#' get_gamepad_axis_movement(0L, 0L)
#'
#' @export
get_gamepad_axis_movement <- function(gamepad, axis) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  if (!is_int(axis)) abort(paste0('`axis` must be an integer, not ', friendly_typeof(axis), '.'), call = NULL)
  get_gamepad_axis_movement_(gamepad, axis)
}

#' Set Gamepad Mappings
#'
#' Set internal gamepad mappings (SDL_GameControllerDB).
#'
#' @param mappings A string.
#'
#' @return A single integer: 1 if the SDL gamepad mapping string was parsed and applied successfully, or 0 if parsing failed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int SetGamepadMappings(const char * mappings);
#' ```
#'
#' @eval .family_seealso("set_gamepad_mappings")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_gamepad_mappings("")
#' })
#'
#' @export
set_gamepad_mappings <- function(mappings) {
  if (!is_const_char_pointer(mappings)) abort(paste0('`mappings` must be a string, not ', friendly_typeof(mappings), '.'), call = NULL)
  set_gamepad_mappings_(mappings)
}

#' Set Gamepad Vibration
#'
#' Set gamepad vibration for both motors (duration in seconds).
#'
#' @param gamepad An integer.
#' @param left_motor A number.
#' @param right_motor A number.
#' @param duration A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetGamepadVibration(int gamepad, float leftMotor, float rightMotor, float duration);
#' ```
#'
#' @eval .family_seealso("set_gamepad_vibration")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_gamepad_vibration(0L, 0.5, 0.5, 0.1)
#' })
#'
#' @export
set_gamepad_vibration <- function(gamepad, left_motor, right_motor, duration) {
  if (!is_int(gamepad)) abort(paste0('`gamepad` must be an integer, not ', friendly_typeof(gamepad), '.'), call = NULL)
  if (!is_float(left_motor)) abort(paste0('`left_motor` must be a number, not ', friendly_typeof(left_motor), '.'), call = NULL)
  if (!is_float(right_motor)) abort(paste0('`right_motor` must be a number, not ', friendly_typeof(right_motor), '.'), call = NULL)
  if (!is_float(duration)) abort(paste0('`duration` must be a number, not ', friendly_typeof(duration), '.'), call = NULL)
  set_gamepad_vibration_(gamepad, left_motor, right_motor, duration)
}

#' Is Mouse Button Pressed
#'
#' Check if mouse button has been pressed once.
#'
#' @param button An integer.
#'
#' @return `TRUE` if `button` was pressed this frame (transition from up to down), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMouseButtonPressed(int button);
#' ```
#'
#' @eval .family_seealso("is_mouse_button_pressed")
#'
#' @examples
#' is_mouse_button_pressed(0L)
#'
#' @export
is_mouse_button_pressed <- function(button) {
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_mouse_button_pressed_(button)
}

#' Is Mouse Button Down
#'
#' Check if mouse button is being pressed.
#'
#' @param button An integer.
#'
#' @return `TRUE` if `button` is currently held down, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMouseButtonDown(int button);
#' ```
#'
#' @eval .family_seealso("is_mouse_button_down")
#'
#' @examples
#' is_mouse_button_down(0L)
#'
#' @export
is_mouse_button_down <- function(button) {
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_mouse_button_down_(button)
}

#' Is Mouse Button Released
#'
#' Check if mouse button has been released once.
#'
#' @param button An integer.
#'
#' @return `TRUE` if `button` was released this frame (transition from down to up), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMouseButtonReleased(int button);
#' ```
#'
#' @eval .family_seealso("is_mouse_button_released")
#'
#' @examples
#' is_mouse_button_released(0L)
#'
#' @export
is_mouse_button_released <- function(button) {
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_mouse_button_released_(button)
}

#' Is Mouse Button Up
#'
#' Check if mouse button is NOT being pressed.
#'
#' @param button An integer.
#'
#' @return `TRUE` if `button` is not currently being pressed, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMouseButtonUp(int button);
#' ```
#'
#' @eval .family_seealso("is_mouse_button_up")
#'
#' @examples
#' is_mouse_button_up(0L)
#'
#' @export
is_mouse_button_up <- function(button) {
  if (!is_int(button)) abort(paste0('`button` must be an integer, not ', friendly_typeof(button), '.'), call = NULL)
  is_mouse_button_up_(button)
}

#' Get Mouse X
#'
#' Get mouse position X.
#'
#'
#' @return A single integer: the current X position of the mouse cursor in pixels, relative to the left edge of the window.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMouseX(void);
#' ```
#'
#' @eval .family_seealso("get_mouse_x")
#'
#' @examples
#' get_mouse_x()
#'
#' @export
get_mouse_x <- function() {
  get_mouse_x_()
}

#' Get Mouse Y
#'
#' Get mouse position Y.
#'
#'
#' @return A single integer: the current Y position of the mouse cursor in pixels, relative to the top edge of the window.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetMouseY(void);
#' ```
#'
#' @eval .family_seealso("get_mouse_y")
#'
#' @examples
#' get_mouse_y()
#'
#' @export
get_mouse_y <- function() {
  get_mouse_y_()
}

#' Get Mouse Position
#'
#' Get mouse position XY.
#'
#'
#' @return A numeric vector of length 2 (x, y): the current position of the mouse cursor in pixels, relative to the top-left of the window.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetMousePosition(void);
#' ```
#'
#' @eval .family_seealso("get_mouse_position")
#'
#' @examples
#' get_mouse_position()
#'
#' @export
get_mouse_position <- function() {
  get_mouse_position_()
}

#' Get Mouse Delta
#'
#' Get mouse delta between frames.
#'
#'
#' @return A numeric vector of length 2 (x, y): the displacement of the mouse cursor between the previous and current frame in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetMouseDelta(void);
#' ```
#'
#' @eval .family_seealso("get_mouse_delta")
#'
#' @examples
#' get_mouse_delta()
#'
#' @export
get_mouse_delta <- function() {
  get_mouse_delta_()
}

#' Set Mouse Position
#'
#' Set mouse position XY.
#'
#' @param x An integer.
#' @param y An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMousePosition(int x, int y);
#' ```
#'
#' @eval .family_seealso("set_mouse_position")
#'
#' @examplesIf interactive() && has_display()
#' with_window({
#'   set_mouse_position(100L, 100L)
#' })
#'
#' @export
set_mouse_position <- function(x, y) {
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  set_mouse_position_(x, y)
}

#' Set Mouse Offset
#'
#' Set mouse offset.
#'
#' @param offset_x An integer.
#' @param offset_y An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMouseOffset(int offsetX, int offsetY);
#' ```
#'
#' @eval .family_seealso("set_mouse_offset")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_mouse_offset(10L, 10L)
#'   set_mouse_offset(0L, 0L)
#' })
#'
#' @export
set_mouse_offset <- function(offset_x, offset_y) {
  if (!is_int(offset_x)) abort(paste0('`offset_x` must be an integer, not ', friendly_typeof(offset_x), '.'), call = NULL)
  if (!is_int(offset_y)) abort(paste0('`offset_y` must be an integer, not ', friendly_typeof(offset_y), '.'), call = NULL)
  set_mouse_offset_(offset_x, offset_y)
}

#' Set Mouse Scale
#'
#' Set mouse scaling.
#'
#' @param scale_x A number.
#' @param scale_y A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMouseScale(float scaleX, float scaleY);
#' ```
#'
#' @eval .family_seealso("set_mouse_scale")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_mouse_scale(2.0, 2.0)
#'   set_mouse_scale(1.0, 1.0)
#' })
#'
#' @export
set_mouse_scale <- function(scale_x, scale_y) {
  if (!is_float(scale_x)) abort(paste0('`scale_x` must be a number, not ', friendly_typeof(scale_x), '.'), call = NULL)
  if (!is_float(scale_y)) abort(paste0('`scale_y` must be a number, not ', friendly_typeof(scale_y), '.'), call = NULL)
  set_mouse_scale_(scale_x, scale_y)
}

#' Get Mouse Wheel Move
#'
#' Get mouse wheel movement for X or Y, whichever is larger.
#'
#'
#' @return A single number: the mouse wheel movement since the previous frame (positive = up/forward), taking the axis with the larger absolute value.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetMouseWheelMove(void);
#' ```
#'
#' @eval .family_seealso("get_mouse_wheel_move")
#'
#' @examples
#' get_mouse_wheel_move()
#'
#' @export
get_mouse_wheel_move <- function() {
  get_mouse_wheel_move_()
}

#' Get Mouse Wheel Move V
#'
#' Get mouse wheel movement for both X and Y.
#'
#'
#' @return A numeric vector of length 2 (x, y): the mouse wheel movement along the X and Y axes since the previous frame.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetMouseWheelMoveV(void);
#' ```
#'
#' @eval .family_seealso("get_mouse_wheel_move_v")
#'
#' @examples
#' get_mouse_wheel_move_v()
#'
#' @export
get_mouse_wheel_move_v <- function() {
  get_mouse_wheel_move_v_()
}

#' Set Mouse Cursor
#'
#' Set mouse cursor.
#'
#' @param cursor An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMouseCursor(int cursor);
#' ```
#'
#' @eval .family_seealso("set_mouse_cursor")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_mouse_cursor(mouse_cursor$crosshair)
#'   set_mouse_cursor(mouse_cursor$default)
#' })
#'
#' @export
set_mouse_cursor <- function(cursor) {
  if (!is_int(cursor)) abort(paste0('`cursor` must be an integer, not ', friendly_typeof(cursor), '.'), call = NULL)
  set_mouse_cursor_(cursor)
}

#' Get Touch X
#'
#' Get touch position X for touch point 0 (relative to screen size).
#'
#'
#' @return A single integer: the X position of touch point 0 in pixels, relative to the left edge of the window.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetTouchX(void);
#' ```
#'
#' @eval .family_seealso("get_touch_x")
#'
#' @examples
#' get_touch_x()
#'
#' @export
get_touch_x <- function() {
  get_touch_x_()
}

#' Get Touch Y
#'
#' Get touch position Y for touch point 0 (relative to screen size).
#'
#'
#' @return A single integer: the Y position of touch point 0 in pixels, relative to the top edge of the window.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetTouchY(void);
#' ```
#'
#' @eval .family_seealso("get_touch_y")
#'
#' @examples
#' get_touch_y()
#'
#' @export
get_touch_y <- function() {
  get_touch_y_()
}

#' Get Touch Position
#'
#' Get touch position XY for a touch point index (relative to screen size).
#'
#' @param index An integer.
#'
#' @return A numeric vector of length 2 (x, y): the position of touch point `index` in pixels, relative to the top-left of the window.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetTouchPosition(int index);
#' ```
#'
#' @eval .family_seealso("get_touch_position")
#'
#' @examples
#' get_touch_position(0L)
#'
#' @export
get_touch_position <- function(index) {
  if (!is_int(index)) abort(paste0('`index` must be an integer, not ', friendly_typeof(index), '.'), call = NULL)
  get_touch_position_(index)
}

#' Get Touch Point Id
#'
#' Get touch point identifier for provided index.
#'
#' @param index An integer.
#'
#' @return A single integer: the identifier of the touch point at `index`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetTouchPointId(int index);
#' ```
#'
#' @eval .family_seealso("get_touch_point_id")
#'
#' @examples
#' get_touch_point_id(0L)
#'
#' @export
get_touch_point_id <- function(index) {
  if (!is_int(index)) abort(paste0('`index` must be an integer, not ', friendly_typeof(index), '.'), call = NULL)
  get_touch_point_id_(index)
}

#' Get Touch Point Count
#'
#' Get number of touch points.
#'
#'
#' @return A single integer: the number of active touch points.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetTouchPointCount(void);
#' ```
#'
#' @eval .family_seealso("get_touch_point_count")
#'
#' @examples
#' get_touch_point_count()
#'
#' @export
get_touch_point_count <- function() {
  get_touch_point_count_()
}

#' Set Gestures Enabled
#'
#' Enable a set of gestures using flags.
#'
#' @param flags A non-negative integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetGesturesEnabled(unsigned int flags);
#' ```
#'
#' @eval .family_seealso("set_gestures_enabled")
#'
#' @examplesIf has_display()
#' with_window({
#'   set_gestures_enabled(1L)   # tap gesture
#' })
#'
#' @export
set_gestures_enabled <- function(flags) {
  if (!is_unsigned_int(flags)) abort(paste0('`flags` must be a non-negative integer, not ', friendly_typeof(flags), '.'), call = NULL)
  set_gestures_enabled_(flags)
}

#' Is Gesture Detected
#'
#' Check if gesture has been detected.
#'
#' @param gesture A non-negative integer.
#'
#' @return `TRUE` if the gesture identified by `gesture` was detected this frame, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsGestureDetected(unsigned int gesture);
#' ```
#'
#' @eval .family_seealso("is_gesture_detected")
#'
#' @examples
#' is_gesture_detected(0L)
#'
#' @export
is_gesture_detected <- function(gesture) {
  if (!is_unsigned_int(gesture)) abort(paste0('`gesture` must be a non-negative integer, not ', friendly_typeof(gesture), '.'), call = NULL)
  is_gesture_detected_(gesture)
}

#' Get Gesture Detected
#'
#' Get latest detected gesture.
#'
#'
#' @return A single integer: a bitmask of the currently active gesture flags (see the `gesture` enum); 0 if no gesture is active.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetGestureDetected(void);
#' ```
#'
#' @eval .family_seealso("get_gesture_detected")
#'
#' @examples
#' get_gesture_detected()
#'
#' @export
get_gesture_detected <- function() {
  get_gesture_detected_()
}

#' Get Gesture Hold Duration
#'
#' Get gesture hold time in seconds.
#'
#'
#' @return A single number: the duration of the current hold gesture in seconds.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetGestureHoldDuration(void);
#' ```
#'
#' @eval .family_seealso("get_gesture_hold_duration")
#'
#' @examples
#' get_gesture_hold_duration()
#'
#' @export
get_gesture_hold_duration <- function() {
  get_gesture_hold_duration_()
}

#' Get Gesture Drag Vector
#'
#' Get gesture drag vector.
#'
#'
#' @return A numeric vector of length 2 (x, y): the displacement of the last drag gesture in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetGestureDragVector(void);
#' ```
#'
#' @eval .family_seealso("get_gesture_drag_vector")
#'
#' @examples
#' get_gesture_drag_vector()
#'
#' @export
get_gesture_drag_vector <- function() {
  get_gesture_drag_vector_()
}

#' Get Gesture Drag Angle
#'
#' Get gesture drag angle.
#'
#'
#' @return A single number: the angle of the last drag gesture in degrees (0 = right, counterclockwise).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetGestureDragAngle(void);
#' ```
#'
#' @eval .family_seealso("get_gesture_drag_angle")
#'
#' @examples
#' get_gesture_drag_angle()
#'
#' @export
get_gesture_drag_angle <- function() {
  get_gesture_drag_angle_()
}

#' Get Gesture Pinch Vector
#'
#' Get gesture pinch delta.
#'
#'
#' @return A numeric vector of length 2 (x, y): the difference vector between the two pinch touch points in pixels.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetGesturePinchVector(void);
#' ```
#'
#' @eval .family_seealso("get_gesture_pinch_vector")
#'
#' @examples
#' get_gesture_pinch_vector()
#'
#' @export
get_gesture_pinch_vector <- function() {
  get_gesture_pinch_vector_()
}

#' Get Gesture Pinch Angle
#'
#' Get gesture pinch angle.
#'
#'
#' @return A single number: the angle between the two pinch touch points in degrees (0 = right, counterclockwise).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetGesturePinchAngle(void);
#' ```
#'
#' @eval .family_seealso("get_gesture_pinch_angle")
#'
#' @examples
#' get_gesture_pinch_angle()
#'
#' @export
get_gesture_pinch_angle <- function() {
  get_gesture_pinch_angle_()
}

#' Set Shapes Texture
#'
#' Set texture and rectangle to be used on shapes drawing.
#'
#' @param texture A texture.
#' @param source A rectangle.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetShapesTexture(Texture2D texture, Rectangle rec);
#' ```
#'
#' @eval .family_seealso("set_shapes_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(32L, 32L, 8L, 8L, "white", "lightgray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   set_shapes_texture(tex, rectangle(0, 0, 32, 32))
#'   out <- raylibr_screenshot(function() draw_rectangle(50L, 50L, 150L, 150L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
set_shapes_texture <- function(texture, source) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_rectangle(source)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(source), '.'), call = NULL)
  set_shapes_texture_(texture, source)
}

#' Get Shapes Texture
#'
#' Get texture that is used for shapes drawing.
#'
#'
#' @return An object of class `texture` with fields `id`, `width`, `height`, `mipmaps`, and `format`: the texture currently used as the source for drawing shapes.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Texture2D GetShapesTexture(void);
#' ```
#'
#' @eval .family_seealso("get_shapes_texture")
#'
#' @examples
#' get_shapes_texture()
#'
#' @export
get_shapes_texture <- function() {
  get_shapes_texture_()
}

#' Get Shapes Texture Rectangle
#'
#' Get texture source rectangle that is used for shapes drawing.
#'
#'
#' @return An object of class `rectangle` with fields `x`, `y`, `width`, and `height`: the source region within the shapes texture used for drawing shapes.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Rectangle GetShapesTextureRectangle(void);
#' ```
#'
#' @eval .family_seealso("get_shapes_texture_rectangle")
#'
#' @examples
#' get_shapes_texture_rectangle()
#'
#' @export
get_shapes_texture_rectangle <- function() {
  get_shapes_texture_rectangle_()
}

#' Draw Pixel
#'
#' Draw a pixel using geometry \\[Can be slow, use with care\\].
#'
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPixel(int posX, int posY, Color color);
#' ```
#'
#' @eval .family_seealso("draw_pixel")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_pixel(100L, 100L, "red"))
#'
#' @export
draw_pixel <- function(pos_x, pos_y, color) {
  lens <- c(length(pos_x), length(pos_y), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_pixel_vectorized_(pos_x, pos_y, color))
  }
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_pixel_(pos_x, pos_y, color)
}

#' Draw Pixel V
#'
#' Draw a pixel using geometry (Vector version) \\[Can be slow, use with care\\].
#'
#' @param position A numeric vector of length 2.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPixelV(Vector2 position, Color color);
#' ```
#'
#' @eval .family_seealso("draw_pixel_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_pixel_v(c(200, 150), "red"))
#'
#' @export
draw_pixel_v <- function(position, color) {
  lens <- c(.vec_len(position), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 2)
    color <- .color_recycle(color, n)
    return(draw_pixel_v_vectorized_(position, color))
  }
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_pixel_v_(position, color)
}

#' Draw Line
#'
#' Draw a line.
#'
#' @param start_pos_x An integer.
#' @param start_pos_y An integer.
#' @param end_pos_x An integer.
#' @param end_pos_y An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawLine(int startPosX, int startPosY, int endPosX, int endPosY, Color color);
#' ```
#'
#' @eval .family_seealso("draw_line")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_line(50L, 250L, 350L, 50L, "red"))
#'
#' @export
draw_line <- function(start_pos_x, start_pos_y, end_pos_x, end_pos_y, color) {
  lens <- c(length(start_pos_x), length(start_pos_y), length(end_pos_x), length(end_pos_y), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos_x <- rep(start_pos_x, length.out = n)
    start_pos_y <- rep(start_pos_y, length.out = n)
    end_pos_x <- rep(end_pos_x, length.out = n)
    end_pos_y <- rep(end_pos_y, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_line_vectorized_(start_pos_x, start_pos_y, end_pos_x, end_pos_y, color))
  }
  if (!is_int(start_pos_x)) abort(paste0('`start_pos_x` must be an integer, not ', friendly_typeof(start_pos_x), '.'), call = NULL)
  if (!is_int(start_pos_y)) abort(paste0('`start_pos_y` must be an integer, not ', friendly_typeof(start_pos_y), '.'), call = NULL)
  if (!is_int(end_pos_x)) abort(paste0('`end_pos_x` must be an integer, not ', friendly_typeof(end_pos_x), '.'), call = NULL)
  if (!is_int(end_pos_y)) abort(paste0('`end_pos_y` must be an integer, not ', friendly_typeof(end_pos_y), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_line_(start_pos_x, start_pos_y, end_pos_x, end_pos_y, color)
}

#' Draw Line V
#'
#' Draw a line (using gl lines).
#'
#' @param start_pos A numeric vector of length 2.
#' @param end_pos A numeric vector of length 2.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawLineV(Vector2 startPos, Vector2 endPos, Color color);
#' ```
#'
#' @eval .family_seealso("draw_line_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_line_v(c(200, 150), c(200, 150), "red"))
#'
#' @export
draw_line_v <- function(start_pos, end_pos, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 2)
    end_pos <- .vec_recycle(end_pos, n, 2)
    color <- .color_recycle(color, n)
    return(draw_line_v_vectorized_(start_pos, end_pos, color))
  }
  if (!is_vector_2(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 2, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_2(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 2, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_line_v_(start_pos, end_pos, color)
}

#' Draw Line Ex
#'
#' Draw a line (using triangles/quads).
#'
#' @param start_pos A numeric vector of length 2.
#' @param end_pos A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawLineEx(Vector2 startPos, Vector2 endPos, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_line_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_line_ex(c(200, 150), c(200, 150), 3.0, "red"))
#'
#' @export
draw_line_ex <- function(start_pos, end_pos, thick, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 2)
    end_pos <- .vec_recycle(end_pos, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_line_ex_vectorized_(start_pos, end_pos, thick, color))
  }
  if (!is_vector_2(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 2, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_2(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 2, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_line_ex_(start_pos, end_pos, thick, color)
}

#' Draw Line Bezier
#'
#' Draw line segment cubic-bezier in-out interpolation.
#'
#' @param start_pos A numeric vector of length 2.
#' @param end_pos A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawLineBezier(Vector2 startPos, Vector2 endPos, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_line_bezier")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_line_bezier(c(200, 150), c(200, 150), 3.0, "red"))
#'
#' @export
draw_line_bezier <- function(start_pos, end_pos, thick, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 2)
    end_pos <- .vec_recycle(end_pos, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_line_bezier_vectorized_(start_pos, end_pos, thick, color))
  }
  if (!is_vector_2(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 2, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_2(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 2, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_line_bezier_(start_pos, end_pos, thick, color)
}

#' Draw Line Dashed
#'
#' Draw a dashed line.
#'
#' @param start_pos A numeric vector of length 2.
#' @param end_pos A numeric vector of length 2.
#' @param dash_size An integer.
#' @param space_size An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawLineDashed(Vector2 startPos, Vector2 endPos, int dashSize, int spaceSize, Color color);
#' ```
#'
#' @eval .family_seealso("draw_line_dashed")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_line_dashed(c(200, 150), c(200, 150), 0L, 0L, "red"))
#'
#' @export
draw_line_dashed <- function(start_pos, end_pos, dash_size, space_size, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(dash_size), length(space_size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 2)
    end_pos <- .vec_recycle(end_pos, n, 2)
    dash_size <- rep(dash_size, length.out = n)
    space_size <- rep(space_size, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_line_dashed_vectorized_(start_pos, end_pos, dash_size, space_size, color))
  }
  if (!is_vector_2(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 2, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_2(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 2, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_int(dash_size)) abort(paste0('`dash_size` must be an integer, not ', friendly_typeof(dash_size), '.'), call = NULL)
  if (!is_int(space_size)) abort(paste0('`space_size` must be an integer, not ', friendly_typeof(space_size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_line_dashed_(start_pos, end_pos, dash_size, space_size, color)
}

#' Draw Triangle
#'
#' Draw a color-filled triangle, counter-clockwise vertex order.
#'
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTriangle(Vector2 v1, Vector2 v2, Vector2 v3, Color color);
#' ```
#'
#' @eval .family_seealso("draw_triangle")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_triangle(c(200, 50), c(100, 250), c(300, 250), "red"))
#'
#' @export
draw_triangle <- function(v1, v2, v3, color) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    color <- .color_recycle(color, n)
    return(draw_triangle_vectorized_(v1, v2, v3, color))
  }
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_triangle_(v1, v2, v3, color)
}

#' Draw Triangle Gradient
#'
#' Draw triangle with interpolated colors, counter-clockwise vertex/color order.
#'
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param c1 A color.
#' @param c2 A color.
#' @param c3 A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTriangleGradient(Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3);
#' ```
#'
#' @eval .family_seealso("draw_triangle_gradient")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_triangle_gradient(c(320, 90), c(160, 390), c(480, 390), "tomato", "gold", "steelblue")
#' })
#'
#' @export
draw_triangle_gradient <- function(v1, v2, v3, c1, c2, c3) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(c1), .color_len(c2), .color_len(c3))
  if (any(lens > 1)) {
    n <- max(lens)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    c1 <- .color_recycle(c1, n)
    c2 <- .color_recycle(c2, n)
    c3 <- .color_recycle(c3, n)
    return(draw_triangle_gradient_vectorized_(v1, v2, v3, c1, c2, c3))
  }
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(c1)) abort(paste0('`c1` must be a color, not ', friendly_typeof(c1), '.'), call = NULL)
  if (!is_color(c2)) abort(paste0('`c2` must be a color, not ', friendly_typeof(c2), '.'), call = NULL)
  if (!is_color(c3)) abort(paste0('`c3` must be a color, not ', friendly_typeof(c3), '.'), call = NULL)
  draw_triangle_gradient_(v1, v2, v3, c1, c2, c3)
}

#' Draw Triangle Lines
#'
#' Draw triangle outline, counter-clockwise vertex order.
#'
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTriangleLines(Vector2 v1, Vector2 v2, Vector2 v3, Color color);
#' ```
#'
#' @eval .family_seealso("draw_triangle_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_triangle_lines(c(200, 50), c(100, 250), c(300, 250), "red"))
#'
#' @export
draw_triangle_lines <- function(v1, v2, v3, color) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    color <- .color_recycle(color, n)
    return(draw_triangle_lines_vectorized_(v1, v2, v3, color))
  }
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_triangle_lines_(v1, v2, v3, color)
}

#' Draw Triangle Lines Ex
#'
#' Draw triangle outline with line thickness, counter-clockwise vertex order.
#'
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTriangleLinesEx(Vector2 v1, Vector2 v2, Vector2 v3, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_triangle_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_triangle_lines_ex(
#'                                   c(200, 50),
#'                                   c(100, 250),
#'                                   c(300, 250),
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_triangle_lines_ex <- function(v1, v2, v3, thick, color) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_triangle_lines_ex_vectorized_(v1, v2, v3, thick, color))
  }
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_triangle_lines_ex_(v1, v2, v3, thick, color)
}

#' Draw Rectangle
#'
#' Draw a color-filled rectangle.
#'
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param width An integer.
#' @param height An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangle(int posX, int posY, int width, int height, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle(100L, 100L, 200L, 100L, "red"))
#'
#' @export
draw_rectangle <- function(pos_x, pos_y, width, height, color) {
  lens <- c(length(pos_x), length(pos_y), length(width), length(height), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_vectorized_(pos_x, pos_y, width, height, color))
  }
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_(pos_x, pos_y, width, height, color)
}

#' Draw Rectangle V
#'
#' Draw a color-filled rectangle (Vector version).
#'
#' @param position A numeric vector of length 2.
#' @param size A numeric vector of length 2.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleV(Vector2 position, Vector2 size, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_v(c(200, 150), c(200, 150), "red"))
#'
#' @export
draw_rectangle_v <- function(position, size, color) {
  lens <- c(.vec_len(position), .vec_len(size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 2)
    size <- .vec_recycle(size, n, 2)
    color <- .color_recycle(color, n)
    return(draw_rectangle_v_vectorized_(position, size, color))
  }
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_2(size)) abort(paste0('`size` must be a numeric vector of length 2, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_v_(position, size, color)
}

#' Draw Rectangle Rec
#'
#' Draw a color-filled rectangle.
#'
#' @param rec A rectangle.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleRec(Rectangle rec, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_rec")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_rec(rectangle(100, 75, 200, 150), "red"))
#'
#' @export
draw_rectangle_rec <- function(rec, color) {
  lens <- c(.struct_len(rec), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_rec_vectorized_(rec, color))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_rec_(rec, color)
}

#' Draw Rectangle Pro
#'
#' Draw a color-filled rectangle with pro parameters.
#'
#' @param rec A rectangle.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectanglePro(Rectangle rec, Vector2 origin, float rotation, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_pro")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_pro(
#'                                   rectangle(100, 75, 200, 150),
#'                                   c(0, 0),
#'                                   0.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_rectangle_pro <- function(rec, origin, rotation, color) {
  lens <- c(.struct_len(rec), .vec_len(origin), length(rotation), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_pro_vectorized_(rec, origin, rotation, color))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_pro_(rec, origin, rotation, color)
}

#' Draw Rectangle Gradient V
#'
#' Draw a vertical-gradient-filled rectangle.
#'
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param width An integer.
#' @param height An integer.
#' @param top A color.
#' @param bottom A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleGradientV(int posX, int posY, int width, int height, Color top, Color bottom);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_gradient_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_gradient_v(100L, 100L, 200L, 100L, "red", "red"))
#'
#' @export
draw_rectangle_gradient_v <- function(pos_x, pos_y, width, height, top, bottom) {
  lens <- c(length(pos_x), length(pos_y), length(width), length(height), .color_len(top), .color_len(bottom))
  if (any(lens > 1)) {
    n <- max(lens)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    top <- .color_recycle(top, n)
    bottom <- .color_recycle(bottom, n)
    return(draw_rectangle_gradient_v_vectorized_(pos_x, pos_y, width, height, top, bottom))
  }
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(top)) abort(paste0('`top` must be a color, not ', friendly_typeof(top), '.'), call = NULL)
  if (!is_color(bottom)) abort(paste0('`bottom` must be a color, not ', friendly_typeof(bottom), '.'), call = NULL)
  draw_rectangle_gradient_v_(pos_x, pos_y, width, height, top, bottom)
}

#' Draw Rectangle Gradient H
#'
#' Draw a horizontal-gradient-filled rectangle.
#'
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param width An integer.
#' @param height An integer.
#' @param left A color.
#' @param right A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleGradientH(int posX, int posY, int width, int height, Color left, Color right);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_gradient_h")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_gradient_h(100L, 100L, 200L, 100L, "red", "red"))
#'
#' @export
draw_rectangle_gradient_h <- function(pos_x, pos_y, width, height, left, right) {
  lens <- c(length(pos_x), length(pos_y), length(width), length(height), .color_len(left), .color_len(right))
  if (any(lens > 1)) {
    n <- max(lens)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    left <- .color_recycle(left, n)
    right <- .color_recycle(right, n)
    return(draw_rectangle_gradient_h_vectorized_(pos_x, pos_y, width, height, left, right))
  }
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(left)) abort(paste0('`left` must be a color, not ', friendly_typeof(left), '.'), call = NULL)
  if (!is_color(right)) abort(paste0('`right` must be a color, not ', friendly_typeof(right), '.'), call = NULL)
  draw_rectangle_gradient_h_(pos_x, pos_y, width, height, left, right)
}

#' Draw Rectangle Gradient Ex
#'
#' Draw a gradient-filled rectangle with custom vertex colors, counter-clockwise color order.
#'
#' @param rec A rectangle.
#' @param top_left A color.
#' @param bottom_left A color.
#' @param bottom_right A color.
#' @param top_right A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleGradientEx(Rectangle rec, Color col1, Color col2, Color col3, Color col4);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_gradient_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_gradient_ex(
#'                                   rectangle(100, 75, 200, 150),
#'                                   "red",
#'                                   "red",
#'                                   "red",
#'                                   "red"
#'                                 ))
#'
#' @export
draw_rectangle_gradient_ex <- function(rec, top_left, bottom_left, bottom_right, top_right) {
  lens <- c(.struct_len(rec), .color_len(top_left), .color_len(bottom_left), .color_len(bottom_right), .color_len(top_right))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    top_left <- .color_recycle(top_left, n)
    bottom_left <- .color_recycle(bottom_left, n)
    bottom_right <- .color_recycle(bottom_right, n)
    top_right <- .color_recycle(top_right, n)
    return(draw_rectangle_gradient_ex_vectorized_(rec, top_left, bottom_left, bottom_right, top_right))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_color(top_left)) abort(paste0('`top_left` must be a color, not ', friendly_typeof(top_left), '.'), call = NULL)
  if (!is_color(bottom_left)) abort(paste0('`bottom_left` must be a color, not ', friendly_typeof(bottom_left), '.'), call = NULL)
  if (!is_color(bottom_right)) abort(paste0('`bottom_right` must be a color, not ', friendly_typeof(bottom_right), '.'), call = NULL)
  if (!is_color(top_right)) abort(paste0('`top_right` must be a color, not ', friendly_typeof(top_right), '.'), call = NULL)
  draw_rectangle_gradient_ex_(rec, top_left, bottom_left, bottom_right, top_right)
}

#' Draw Rectangle Lines
#'
#' Draw rectangle outline.
#'
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param width An integer.
#' @param height An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleLines(int posX, int posY, int width, int height, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_lines(100L, 100L, 200L, 100L, "red"))
#'
#' @export
draw_rectangle_lines <- function(pos_x, pos_y, width, height, color) {
  lens <- c(length(pos_x), length(pos_y), length(width), length(height), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_lines_vectorized_(pos_x, pos_y, width, height, color))
  }
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_lines_(pos_x, pos_y, width, height, color)
}

#' Draw Rectangle Lines Ex
#'
#' Draw rectangle outline with line thickness.
#'
#' @param rec A rectangle.
#' @param line_thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleLinesEx(Rectangle rec, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_lines_ex(rectangle(100, 75, 200, 150), 3.0, "red"))
#'
#' @export
draw_rectangle_lines_ex <- function(rec, line_thick, color) {
  lens <- c(.struct_len(rec), length(line_thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    line_thick <- rep(line_thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_lines_ex_vectorized_(rec, line_thick, color))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_float(line_thick)) abort(paste0('`line_thick` must be a number, not ', friendly_typeof(line_thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_lines_ex_(rec, line_thick, color)
}

#' Draw Rectangle Rounded
#'
#' Draw rectangle with rounded edges.
#'
#' @param rec A rectangle.
#' @param roundness A number.
#' @param segments An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleRounded(Rectangle rec, float roundness, int segments, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_rounded")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_rounded(
#'                                   rectangle(100, 75, 200, 150),
#'                                   0.3,
#'                                   36L,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_rectangle_rounded <- function(rec, roundness, segments, color) {
  lens <- c(.struct_len(rec), length(roundness), length(segments), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    roundness <- rep(roundness, length.out = n)
    segments <- rep(segments, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_rounded_vectorized_(rec, roundness, segments, color))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_float(roundness)) abort(paste0('`roundness` must be a number, not ', friendly_typeof(roundness), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_rounded_(rec, roundness, segments, color)
}

#' Draw Rectangle Rounded Lines
#'
#' Draw rectangle lines with rounded edges.
#'
#' @param rec A rectangle.
#' @param roundness A number.
#' @param segments An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleRoundedLines(Rectangle rec, float roundness, int segments, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_rounded_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_rounded_lines(
#'                                   rectangle(100, 75, 200, 150),
#'                                   0.3,
#'                                   36L,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_rectangle_rounded_lines <- function(rec, roundness, segments, color) {
  lens <- c(.struct_len(rec), length(roundness), length(segments), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    roundness <- rep(roundness, length.out = n)
    segments <- rep(segments, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_rounded_lines_vectorized_(rec, roundness, segments, color))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_float(roundness)) abort(paste0('`roundness` must be a number, not ', friendly_typeof(roundness), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_rounded_lines_(rec, roundness, segments, color)
}

#' Draw Rectangle Rounded Lines Ex
#'
#' Draw rectangle lines with rounded edges outline and line thickness.
#'
#' @param rec A rectangle.
#' @param roundness A number.
#' @param segments An integer.
#' @param line_thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRectangleRoundedLinesEx(Rectangle rec, float roundness, int segments, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_rectangle_rounded_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_rectangle_rounded_lines_ex(
#'                                   rectangle(100, 75, 200, 150),
#'                                   0.3,
#'                                   36L,
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_rectangle_rounded_lines_ex <- function(rec, roundness, segments, line_thick, color) {
  lens <- c(.struct_len(rec), length(roundness), length(segments), length(line_thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    rec <- .struct_recycle(rec, n)
    roundness <- rep(roundness, length.out = n)
    segments <- rep(segments, length.out = n)
    line_thick <- rep(line_thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_rectangle_rounded_lines_ex_vectorized_(rec, roundness, segments, line_thick, color))
  }
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_float(roundness)) abort(paste0('`roundness` must be a number, not ', friendly_typeof(roundness), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_float(line_thick)) abort(paste0('`line_thick` must be a number, not ', friendly_typeof(line_thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_rectangle_rounded_lines_ex_(rec, roundness, segments, line_thick, color)
}

#' Draw Poly
#'
#' Draw a polygon of n sides.
#'
#' @param center A numeric vector of length 2.
#' @param sides An integer.
#' @param radius A number.
#' @param rotation A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPoly(Vector2 center, int sides, float radius, float rotation, Color color);
#' ```
#'
#' @eval .family_seealso("draw_poly")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_poly(c(200, 150), 6L, 80.0, 0.0, "red"))
#'
#' @export
draw_poly <- function(center, sides, radius, rotation, color) {
  lens <- c(.vec_len(center), length(sides), length(radius), length(rotation), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    sides <- rep(sides, length.out = n)
    radius <- rep(radius, length.out = n)
    rotation <- rep(rotation, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_poly_vectorized_(center, sides, radius, rotation, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_poly_(center, sides, radius, rotation, color)
}

#' Draw Poly Lines
#'
#' Draw a polygon outline of n sides.
#'
#' @param center A numeric vector of length 2.
#' @param sides An integer.
#' @param radius A number.
#' @param rotation A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPolyLines(Vector2 center, int sides, float radius, float rotation, Color color);
#' ```
#'
#' @eval .family_seealso("draw_poly_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_poly_lines(c(200, 150), 6L, 80.0, 0.0, "red"))
#'
#' @export
draw_poly_lines <- function(center, sides, radius, rotation, color) {
  lens <- c(.vec_len(center), length(sides), length(radius), length(rotation), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    sides <- rep(sides, length.out = n)
    radius <- rep(radius, length.out = n)
    rotation <- rep(rotation, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_poly_lines_vectorized_(center, sides, radius, rotation, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_poly_lines_(center, sides, radius, rotation, color)
}

#' Draw Poly Lines Ex
#'
#' Draw a polygon outline of n sides with line thickness.
#'
#' @param center A numeric vector of length 2.
#' @param sides An integer.
#' @param radius A number.
#' @param rotation A number.
#' @param line_thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPolyLinesEx(Vector2 center, int sides, float radius, float rotation, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_poly_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_poly_lines_ex(c(200, 150), 6L, 80.0, 0.0, 3.0, "red"))
#'
#' @export
draw_poly_lines_ex <- function(center, sides, radius, rotation, line_thick, color) {
  lens <- c(.vec_len(center), length(sides), length(radius), length(rotation), length(line_thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    sides <- rep(sides, length.out = n)
    radius <- rep(radius, length.out = n)
    rotation <- rep(rotation, length.out = n)
    line_thick <- rep(line_thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_poly_lines_ex_vectorized_(center, sides, radius, rotation, line_thick, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_float(line_thick)) abort(paste0('`line_thick` must be a number, not ', friendly_typeof(line_thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_poly_lines_ex_(center, sides, radius, rotation, line_thick, color)
}

#' Draw Circle
#'
#' Draw a color-filled circle.
#'
#' @param center_x An integer.
#' @param center_y An integer.
#' @param radius A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircle(int centerX, int centerY, float radius, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_circle(200L, 150L, 80.0, "yellow")
#'   draw_circle(210L, 160L, 80.0, color_alpha("white", 0.3))
#' })
#'
#' @export
draw_circle <- function(center_x, center_y, radius, color) {
  lens <- c(length(center_x), length(center_y), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_x <- rep(center_x, length.out = n)
    center_y <- rep(center_y, length.out = n)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_vectorized_(center_x, center_y, radius, color))
  }
  if (!is_int(center_x)) abort(paste0('`center_x` must be an integer, not ', friendly_typeof(center_x), '.'), call = NULL)
  if (!is_int(center_y)) abort(paste0('`center_y` must be an integer, not ', friendly_typeof(center_y), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_(center_x, center_y, radius, color)
}

#' Draw Circle V
#'
#' Draw a color-filled circle (Vector version).
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleV(Vector2 center, float radius, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_v(c(200, 150), 80.0, "red"))
#'
#' @export
draw_circle_v <- function(center, radius, color) {
  lens <- c(.vec_len(center), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_v_vectorized_(center, radius, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_v_(center, radius, color)
}

#' Draw Circle Gradient
#'
#' Draw a gradient-filled circle.
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param inner A color.
#' @param outer A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleGradient(Vector2 center, float radius, Color inner, Color outer);
#' ```
#'
#' @eval .family_seealso("draw_circle_gradient")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_gradient(c(200, 150), 80.0, "red", "red"))
#'
#' @export
draw_circle_gradient <- function(center, radius, inner, outer) {
  lens <- c(.vec_len(center), length(radius), .color_len(inner), .color_len(outer))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    inner <- .color_recycle(inner, n)
    outer <- .color_recycle(outer, n)
    return(draw_circle_gradient_vectorized_(center, radius, inner, outer))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(inner)) abort(paste0('`inner` must be a color, not ', friendly_typeof(inner), '.'), call = NULL)
  if (!is_color(outer)) abort(paste0('`outer` must be a color, not ', friendly_typeof(outer), '.'), call = NULL)
  draw_circle_gradient_(center, radius, inner, outer)
}

#' Draw Circle Sector
#'
#' Draw a piece of a circle.
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param start_angle A number.
#' @param end_angle A number.
#' @param segments An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleSector(Vector2 center, float radius, float startAngle, float endAngle, int segments, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_sector")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_sector(c(200, 150), 80.0, 0.0, 270.0, 36L, "red"))
#'
#' @export
draw_circle_sector <- function(center, radius, start_angle, end_angle, segments, color) {
  lens <- c(.vec_len(center), length(radius), length(start_angle), length(end_angle), length(segments), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    start_angle <- rep(start_angle, length.out = n)
    end_angle <- rep(end_angle, length.out = n)
    segments <- rep(segments, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_sector_vectorized_(center, radius, start_angle, end_angle, segments, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(start_angle)) abort(paste0('`start_angle` must be a number, not ', friendly_typeof(start_angle), '.'), call = NULL)
  if (!is_float(end_angle)) abort(paste0('`end_angle` must be a number, not ', friendly_typeof(end_angle), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_sector_(center, radius, start_angle, end_angle, segments, color)
}

#' Draw Circle Sector Lines
#'
#' Draw circle sector outline.
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param start_angle A number.
#' @param end_angle A number.
#' @param segments An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleSectorLines(Vector2 center, float radius, float startAngle, float endAngle, int segments, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_sector_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_sector_lines(
#'                                   c(200, 150),
#'                                   80.0,
#'                                   0.0,
#'                                   270.0,
#'                                   36L,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_circle_sector_lines <- function(center, radius, start_angle, end_angle, segments, color) {
  lens <- c(.vec_len(center), length(radius), length(start_angle), length(end_angle), length(segments), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    start_angle <- rep(start_angle, length.out = n)
    end_angle <- rep(end_angle, length.out = n)
    segments <- rep(segments, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_sector_lines_vectorized_(center, radius, start_angle, end_angle, segments, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(start_angle)) abort(paste0('`start_angle` must be a number, not ', friendly_typeof(start_angle), '.'), call = NULL)
  if (!is_float(end_angle)) abort(paste0('`end_angle` must be a number, not ', friendly_typeof(end_angle), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_sector_lines_(center, radius, start_angle, end_angle, segments, color)
}

#' Draw Circle Sector Lines Ex
#'
#' Draw circle sector outline with thickness.
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param start_angle A number.
#' @param end_angle A number.
#' @param segments An integer.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleSectorLinesEx(Vector2 center, float radius, float startAngle, float endAngle, int segments, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_sector_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_sector_lines_ex(
#'                                   c(200, 150),
#'                                   80.0,
#'                                   0.0,
#'                                   270.0,
#'                                   36L,
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_circle_sector_lines_ex <- function(center, radius, start_angle, end_angle, segments, thick, color) {
  lens <- c(.vec_len(center), length(radius), length(start_angle), length(end_angle), length(segments), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    start_angle <- rep(start_angle, length.out = n)
    end_angle <- rep(end_angle, length.out = n)
    segments <- rep(segments, length.out = n)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_sector_lines_ex_vectorized_(center, radius, start_angle, end_angle, segments, thick, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(start_angle)) abort(paste0('`start_angle` must be a number, not ', friendly_typeof(start_angle), '.'), call = NULL)
  if (!is_float(end_angle)) abort(paste0('`end_angle` must be a number, not ', friendly_typeof(end_angle), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_sector_lines_ex_(center, radius, start_angle, end_angle, segments, thick, color)
}

#' Draw Circle Lines
#'
#' Draw circle outline.
#'
#' @param center_x An integer.
#' @param center_y An integer.
#' @param radius A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleLines(int centerX, int centerY, float radius, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_lines(200L, 150L, 80.0, "red"))
#'
#' @export
draw_circle_lines <- function(center_x, center_y, radius, color) {
  lens <- c(length(center_x), length(center_y), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_x <- rep(center_x, length.out = n)
    center_y <- rep(center_y, length.out = n)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_lines_vectorized_(center_x, center_y, radius, color))
  }
  if (!is_int(center_x)) abort(paste0('`center_x` must be an integer, not ', friendly_typeof(center_x), '.'), call = NULL)
  if (!is_int(center_y)) abort(paste0('`center_y` must be an integer, not ', friendly_typeof(center_y), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_lines_(center_x, center_y, radius, color)
}

#' Draw Circle Lines V
#'
#' Draw circle outline (Vector version).
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleLinesV(Vector2 center, float radius, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_lines_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_lines_v(c(200, 150), 80.0, "red"))
#'
#' @export
draw_circle_lines_v <- function(center, radius, color) {
  lens <- c(.vec_len(center), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_lines_v_vectorized_(center, radius, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_lines_v_(center, radius, color)
}

#' Draw Circle Lines Ex
#'
#' Draw circle outline with line thickness.
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircleLinesEx(Vector2 center, float radius, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_circle_lines_ex(c(200, 150), 80.0, 3.0, "red"))
#'
#' @export
draw_circle_lines_ex <- function(center, radius, thick, color) {
  lens <- c(.vec_len(center), length(radius), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_lines_ex_vectorized_(center, radius, thick, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_lines_ex_(center, radius, thick, color)
}

#' Draw Ellipse
#'
#' Draw ellipse.
#'
#' @param center_x An integer.
#' @param center_y An integer.
#' @param radius_h A number.
#' @param radius_v A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawEllipse(int centerX, int centerY, float radiusH, float radiusV, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ellipse")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_ellipse(200L, 150L, 80.0, 80.0, "red"))
#'
#' @export
draw_ellipse <- function(center_x, center_y, radius_h, radius_v, color) {
  lens <- c(length(center_x), length(center_y), length(radius_h), length(radius_v), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_x <- rep(center_x, length.out = n)
    center_y <- rep(center_y, length.out = n)
    radius_h <- rep(radius_h, length.out = n)
    radius_v <- rep(radius_v, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ellipse_vectorized_(center_x, center_y, radius_h, radius_v, color))
  }
  if (!is_int(center_x)) abort(paste0('`center_x` must be an integer, not ', friendly_typeof(center_x), '.'), call = NULL)
  if (!is_int(center_y)) abort(paste0('`center_y` must be an integer, not ', friendly_typeof(center_y), '.'), call = NULL)
  if (!is_float(radius_h)) abort(paste0('`radius_h` must be a number, not ', friendly_typeof(radius_h), '.'), call = NULL)
  if (!is_float(radius_v)) abort(paste0('`radius_v` must be a number, not ', friendly_typeof(radius_v), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ellipse_(center_x, center_y, radius_h, radius_v, color)
}

#' Draw Ellipse V
#'
#' Draw ellipse (Vector version).
#'
#' @param center A numeric vector of length 2.
#' @param radius_h A number.
#' @param radius_v A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawEllipseV(Vector2 center, float radiusH, float radiusV, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ellipse_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_ellipse_v(c(200, 150), 80.0, 80.0, "red"))
#'
#' @export
draw_ellipse_v <- function(center, radius_h, radius_v, color) {
  lens <- c(.vec_len(center), length(radius_h), length(radius_v), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius_h <- rep(radius_h, length.out = n)
    radius_v <- rep(radius_v, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ellipse_v_vectorized_(center, radius_h, radius_v, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius_h)) abort(paste0('`radius_h` must be a number, not ', friendly_typeof(radius_h), '.'), call = NULL)
  if (!is_float(radius_v)) abort(paste0('`radius_v` must be a number, not ', friendly_typeof(radius_v), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ellipse_v_(center, radius_h, radius_v, color)
}

#' Draw Ellipse Lines
#'
#' Draw ellipse outline.
#'
#' @param center_x An integer.
#' @param center_y An integer.
#' @param radius_h A number.
#' @param radius_v A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawEllipseLines(int centerX, int centerY, float radiusH, float radiusV, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ellipse_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_ellipse_lines(200L, 150L, 80.0, 80.0, "red"))
#'
#' @export
draw_ellipse_lines <- function(center_x, center_y, radius_h, radius_v, color) {
  lens <- c(length(center_x), length(center_y), length(radius_h), length(radius_v), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_x <- rep(center_x, length.out = n)
    center_y <- rep(center_y, length.out = n)
    radius_h <- rep(radius_h, length.out = n)
    radius_v <- rep(radius_v, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ellipse_lines_vectorized_(center_x, center_y, radius_h, radius_v, color))
  }
  if (!is_int(center_x)) abort(paste0('`center_x` must be an integer, not ', friendly_typeof(center_x), '.'), call = NULL)
  if (!is_int(center_y)) abort(paste0('`center_y` must be an integer, not ', friendly_typeof(center_y), '.'), call = NULL)
  if (!is_float(radius_h)) abort(paste0('`radius_h` must be a number, not ', friendly_typeof(radius_h), '.'), call = NULL)
  if (!is_float(radius_v)) abort(paste0('`radius_v` must be a number, not ', friendly_typeof(radius_v), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ellipse_lines_(center_x, center_y, radius_h, radius_v, color)
}

#' Draw Ellipse Lines V
#'
#' Draw ellipse outline (Vector version).
#'
#' @param center A numeric vector of length 2.
#' @param radius_h A number.
#' @param radius_v A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawEllipseLinesV(Vector2 center, float radiusH, float radiusV, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ellipse_lines_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_ellipse_lines_v(c(200, 150), 80.0, 80.0, "red"))
#'
#' @export
draw_ellipse_lines_v <- function(center, radius_h, radius_v, color) {
  lens <- c(.vec_len(center), length(radius_h), length(radius_v), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius_h <- rep(radius_h, length.out = n)
    radius_v <- rep(radius_v, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ellipse_lines_v_vectorized_(center, radius_h, radius_v, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius_h)) abort(paste0('`radius_h` must be a number, not ', friendly_typeof(radius_h), '.'), call = NULL)
  if (!is_float(radius_v)) abort(paste0('`radius_v` must be a number, not ', friendly_typeof(radius_v), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ellipse_lines_v_(center, radius_h, radius_v, color)
}

#' Draw Ellipse Lines Ex
#'
#' Draw ellipse outline with line thickness.
#'
#' @param center A numeric vector of length 2.
#' @param radius_h A number.
#' @param radius_v A number.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawEllipseLinesEx(Vector2 center, float radiusH, float radiusV, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ellipse_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_ellipse_lines_ex(c(320, 240), 200, 100, 6, "tomato")
#' })
#'
#' @export
draw_ellipse_lines_ex <- function(center, radius_h, radius_v, thick, color) {
  lens <- c(.vec_len(center), length(radius_h), length(radius_v), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    radius_h <- rep(radius_h, length.out = n)
    radius_v <- rep(radius_v, length.out = n)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ellipse_lines_ex_vectorized_(center, radius_h, radius_v, thick, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius_h)) abort(paste0('`radius_h` must be a number, not ', friendly_typeof(radius_h), '.'), call = NULL)
  if (!is_float(radius_v)) abort(paste0('`radius_v` must be a number, not ', friendly_typeof(radius_v), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ellipse_lines_ex_(center, radius_h, radius_v, thick, color)
}

#' Draw Ring
#'
#' Draw ring.
#'
#' @param center A numeric vector of length 2.
#' @param inner_radius A number.
#' @param outer_radius A number.
#' @param start_angle A number.
#' @param end_angle A number.
#' @param segments An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRing(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ring")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_ring(c(200, 150), 80.0, 80.0, 0.0, 270.0, 36L, "red"))
#'
#' @export
draw_ring <- function(center, inner_radius, outer_radius, start_angle, end_angle, segments, color) {
  lens <- c(.vec_len(center), length(inner_radius), length(outer_radius), length(start_angle), length(end_angle), length(segments), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    inner_radius <- rep(inner_radius, length.out = n)
    outer_radius <- rep(outer_radius, length.out = n)
    start_angle <- rep(start_angle, length.out = n)
    end_angle <- rep(end_angle, length.out = n)
    segments <- rep(segments, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ring_vectorized_(center, inner_radius, outer_radius, start_angle, end_angle, segments, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(inner_radius)) abort(paste0('`inner_radius` must be a number, not ', friendly_typeof(inner_radius), '.'), call = NULL)
  if (!is_float(outer_radius)) abort(paste0('`outer_radius` must be a number, not ', friendly_typeof(outer_radius), '.'), call = NULL)
  if (!is_float(start_angle)) abort(paste0('`start_angle` must be a number, not ', friendly_typeof(start_angle), '.'), call = NULL)
  if (!is_float(end_angle)) abort(paste0('`end_angle` must be a number, not ', friendly_typeof(end_angle), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ring_(center, inner_radius, outer_radius, start_angle, end_angle, segments, color)
}

#' Draw Ring Lines
#'
#' Draw ring outline.
#'
#' @param center A numeric vector of length 2.
#' @param inner_radius A number.
#' @param outer_radius A number.
#' @param start_angle A number.
#' @param end_angle A number.
#' @param segments An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRingLines(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ring_lines")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_ring_lines(c(200, 150), 80.0, 80.0, 0.0, 270.0, 36L, "red"))
#'
#' @export
draw_ring_lines <- function(center, inner_radius, outer_radius, start_angle, end_angle, segments, color) {
  lens <- c(.vec_len(center), length(inner_radius), length(outer_radius), length(start_angle), length(end_angle), length(segments), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    inner_radius <- rep(inner_radius, length.out = n)
    outer_radius <- rep(outer_radius, length.out = n)
    start_angle <- rep(start_angle, length.out = n)
    end_angle <- rep(end_angle, length.out = n)
    segments <- rep(segments, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ring_lines_vectorized_(center, inner_radius, outer_radius, start_angle, end_angle, segments, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(inner_radius)) abort(paste0('`inner_radius` must be a number, not ', friendly_typeof(inner_radius), '.'), call = NULL)
  if (!is_float(outer_radius)) abort(paste0('`outer_radius` must be a number, not ', friendly_typeof(outer_radius), '.'), call = NULL)
  if (!is_float(start_angle)) abort(paste0('`start_angle` must be a number, not ', friendly_typeof(start_angle), '.'), call = NULL)
  if (!is_float(end_angle)) abort(paste0('`end_angle` must be a number, not ', friendly_typeof(end_angle), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ring_lines_(center, inner_radius, outer_radius, start_angle, end_angle, segments, color)
}

#' Draw Ring Lines Ex
#'
#' Draw ring outline with line thickness.
#'
#' @param center A numeric vector of length 2.
#' @param inner_radius A number.
#' @param outer_radius A number.
#' @param start_angle A number.
#' @param end_angle A number.
#' @param segments An integer.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRingLinesEx(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ring_lines_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_ring_lines_ex(c(320, 240), 80, 160, 0, 270, 36L, 6, "steelblue")
#' })
#'
#' @export
draw_ring_lines_ex <- function(center, inner_radius, outer_radius, start_angle, end_angle, segments, thick, color) {
  lens <- c(.vec_len(center), length(inner_radius), length(outer_radius), length(start_angle), length(end_angle), length(segments), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 2)
    inner_radius <- rep(inner_radius, length.out = n)
    outer_radius <- rep(outer_radius, length.out = n)
    start_angle <- rep(start_angle, length.out = n)
    end_angle <- rep(end_angle, length.out = n)
    segments <- rep(segments, length.out = n)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_ring_lines_ex_vectorized_(center, inner_radius, outer_radius, start_angle, end_angle, segments, thick, color))
  }
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(inner_radius)) abort(paste0('`inner_radius` must be a number, not ', friendly_typeof(inner_radius), '.'), call = NULL)
  if (!is_float(outer_radius)) abort(paste0('`outer_radius` must be a number, not ', friendly_typeof(outer_radius), '.'), call = NULL)
  if (!is_float(start_angle)) abort(paste0('`start_angle` must be a number, not ', friendly_typeof(start_angle), '.'), call = NULL)
  if (!is_float(end_angle)) abort(paste0('`end_angle` must be a number, not ', friendly_typeof(end_angle), '.'), call = NULL)
  if (!is_int(segments)) abort(paste0('`segments` must be an integer, not ', friendly_typeof(segments), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ring_lines_ex_(center, inner_radius, outer_radius, start_angle, end_angle, segments, thick, color)
}

#' Draw Spline Segment Linear
#'
#' Draw spline segment: Linear, 2 points.
#'
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSplineSegmentLinear(Vector2 p1, Vector2 p2, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_spline_segment_linear")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_spline_segment_linear(c(200, 50), c(100, 250), 3.0, "red"))
#'
#' @export
draw_spline_segment_linear <- function(p1, p2, thick, color) {
  lens <- c(.vec_len(p1), .vec_len(p2), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    p1 <- .vec_recycle(p1, n, 2)
    p2 <- .vec_recycle(p2, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_spline_segment_linear_vectorized_(p1, p2, thick, color))
  }
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_spline_segment_linear_(p1, p2, thick, color)
}

#' Draw Spline Segment Basis
#'
#' Draw spline segment: B-Spline, 4 points.
#'
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#' @param p4 A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSplineSegmentBasis(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_spline_segment_basis")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_spline_segment_basis(
#'                                   c(200, 50),
#'                                   c(100, 250),
#'                                   c(300, 250),
#'                                   c(350, 100),
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_spline_segment_basis <- function(p1, p2, p3, p4, thick, color) {
  lens <- c(.vec_len(p1), .vec_len(p2), .vec_len(p3), .vec_len(p4), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    p1 <- .vec_recycle(p1, n, 2)
    p2 <- .vec_recycle(p2, n, 2)
    p3 <- .vec_recycle(p3, n, 2)
    p4 <- .vec_recycle(p4, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_spline_segment_basis_vectorized_(p1, p2, p3, p4, thick, color))
  }
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_vector_2(p4)) abort(paste0('`p4` must be a numeric vector of length 2, not ', friendly_typeof(p4), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_spline_segment_basis_(p1, p2, p3, p4, thick, color)
}

#' Draw Spline Segment Catmull Rom
#'
#' Draw spline segment: Catmull-Rom, 4 points.
#'
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#' @param p4 A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSplineSegmentCatmullRom(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_spline_segment_catmull_rom")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_spline_segment_catmull_rom(
#'                                   c(200, 50),
#'                                   c(100, 250),
#'                                   c(300, 250),
#'                                   c(350, 100),
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_spline_segment_catmull_rom <- function(p1, p2, p3, p4, thick, color) {
  lens <- c(.vec_len(p1), .vec_len(p2), .vec_len(p3), .vec_len(p4), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    p1 <- .vec_recycle(p1, n, 2)
    p2 <- .vec_recycle(p2, n, 2)
    p3 <- .vec_recycle(p3, n, 2)
    p4 <- .vec_recycle(p4, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_spline_segment_catmull_rom_vectorized_(p1, p2, p3, p4, thick, color))
  }
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_vector_2(p4)) abort(paste0('`p4` must be a numeric vector of length 2, not ', friendly_typeof(p4), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_spline_segment_catmull_rom_(p1, p2, p3, p4, thick, color)
}

#' Draw Spline Segment Bezier Quadratic
#'
#' Draw spline segment: Quadratic Bezier, 2 points, 1 control point.
#'
#' @param p1 A numeric vector of length 2.
#' @param c2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSplineSegmentBezierQuadratic(Vector2 p1, Vector2 c2, Vector2 p3, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_spline_segment_bezier_quadratic")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_spline_segment_bezier_quadratic(
#'                                   c(200, 50),
#'                                   c(200, 150),
#'                                   c(300, 250),
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_spline_segment_bezier_quadratic <- function(p1, c2, p3, thick, color) {
  lens <- c(.vec_len(p1), .vec_len(c2), .vec_len(p3), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    p1 <- .vec_recycle(p1, n, 2)
    c2 <- .vec_recycle(c2, n, 2)
    p3 <- .vec_recycle(p3, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_spline_segment_bezier_quadratic_vectorized_(p1, c2, p3, thick, color))
  }
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(c2)) abort(paste0('`c2` must be a numeric vector of length 2, not ', friendly_typeof(c2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_spline_segment_bezier_quadratic_(p1, c2, p3, thick, color)
}

#' Draw Spline Segment Bezier Cubic
#'
#' Draw spline segment: Cubic Bezier, 2 points, 2 control points.
#'
#' @param p1 A numeric vector of length 2.
#' @param c2 A numeric vector of length 2.
#' @param c3 A numeric vector of length 2.
#' @param p4 A numeric vector of length 2.
#' @param thick A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSplineSegmentBezierCubic(Vector2 p1, Vector2 c2, Vector2 c3, Vector2 p4, float thick, Color color);
#' ```
#'
#' @eval .family_seealso("draw_spline_segment_bezier_cubic")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_spline_segment_bezier_cubic(
#'                                   c(200, 50),
#'                                   c(200, 150),
#'                                   c(200, 150),
#'                                   c(350, 100),
#'                                   3.0,
#'                                   "red"
#'                                 ))
#'
#' @export
draw_spline_segment_bezier_cubic <- function(p1, c2, c3, p4, thick, color) {
  lens <- c(.vec_len(p1), .vec_len(c2), .vec_len(c3), .vec_len(p4), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    p1 <- .vec_recycle(p1, n, 2)
    c2 <- .vec_recycle(c2, n, 2)
    c3 <- .vec_recycle(c3, n, 2)
    p4 <- .vec_recycle(p4, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_spline_segment_bezier_cubic_vectorized_(p1, c2, c3, p4, thick, color))
  }
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(c2)) abort(paste0('`c2` must be a numeric vector of length 2, not ', friendly_typeof(c2), '.'), call = NULL)
  if (!is_vector_2(c3)) abort(paste0('`c3` must be a numeric vector of length 2, not ', friendly_typeof(c3), '.'), call = NULL)
  if (!is_vector_2(p4)) abort(paste0('`p4` must be a numeric vector of length 2, not ', friendly_typeof(p4), '.'), call = NULL)
  if (!is_float(thick)) abort(paste0('`thick` must be a number, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_spline_segment_bezier_cubic_(p1, c2, c3, p4, thick, color)
}

#' Get Spline Point Linear
#'
#' Get (evaluate) spline point: Linear.
#'
#' @param start_pos A numeric vector of length 2.
#' @param end_pos A numeric vector of length 2.
#' @param t A number.
#'
#' @return A numeric vector of length 2 (x, y): the linearly interpolated point between `start_pos` and `end_pos` at parameter `t` (0.0 = `start_pos`, 1.0 = `end_pos`).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetSplinePointLinear(Vector2 startPos, Vector2 endPos, float t);
#' ```
#'
#' @eval .family_seealso("get_spline_point_linear")
#'
#' @examples
#' get_spline_point_linear(c(100, 100), c(100, 100), 0.0)
#'
#' @export
get_spline_point_linear <- function(start_pos, end_pos, t) {
  if (!is_vector_2(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 2, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_2(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 2, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(t)) abort(paste0('`t` must be a number, not ', friendly_typeof(t), '.'), call = NULL)
  get_spline_point_linear_(start_pos, end_pos, t)
}

#' Get Spline Point Basis
#'
#' Get (evaluate) spline point: B-Spline.
#'
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#' @param p4 A numeric vector of length 2.
#' @param t A number.
#'
#' @return A numeric vector of length 2 (x, y): the point on the B-Spline at parameter `t` (0.0 to 1.0), defined by control points `p1`, `p2`, `p3`, and `p4`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetSplinePointBasis(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float t);
#' ```
#'
#' @eval .family_seealso("get_spline_point_basis")
#'
#' @examples
#' get_spline_point_basis(c(100, 100), c(100, 100), c(100, 100), c(100, 100), 0.0)
#'
#' @export
get_spline_point_basis <- function(p1, p2, p3, p4, t) {
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_vector_2(p4)) abort(paste0('`p4` must be a numeric vector of length 2, not ', friendly_typeof(p4), '.'), call = NULL)
  if (!is_float(t)) abort(paste0('`t` must be a number, not ', friendly_typeof(t), '.'), call = NULL)
  get_spline_point_basis_(p1, p2, p3, p4, t)
}

#' Get Spline Point Catmull Rom
#'
#' Get (evaluate) spline point: Catmull-Rom.
#'
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#' @param p4 A numeric vector of length 2.
#' @param t A number.
#'
#' @return A numeric vector of length 2 (x, y): the point on the Catmull-Rom spline at parameter `t` (0.0 to 1.0), defined by four control points `p1`, `p2`, `p3`, and `p4`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetSplinePointCatmullRom(Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float t);
#' ```
#'
#' @eval .family_seealso("get_spline_point_catmull_rom")
#'
#' @examples
#' get_spline_point_catmull_rom(c(100, 100), c(100, 100), c(100, 100), c(100, 100), 0.0)
#'
#' @export
get_spline_point_catmull_rom <- function(p1, p2, p3, p4, t) {
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_vector_2(p4)) abort(paste0('`p4` must be a numeric vector of length 2, not ', friendly_typeof(p4), '.'), call = NULL)
  if (!is_float(t)) abort(paste0('`t` must be a number, not ', friendly_typeof(t), '.'), call = NULL)
  get_spline_point_catmull_rom_(p1, p2, p3, p4, t)
}

#' Get Spline Point Bezier Quadratic
#'
#' Get (evaluate) spline point: Quadratic Bezier.
#'
#' @param p1 A numeric vector of length 2.
#' @param c2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#' @param t A number.
#'
#' @return A numeric vector of length 2 (x, y): the point on the quadratic Bezier curve at parameter `t` (0.0 to 1.0), with endpoints `p1` and `p3` and control point `c2`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetSplinePointBezierQuadratic(Vector2 p1, Vector2 c2, Vector2 p3, float t);
#' ```
#'
#' @eval .family_seealso("get_spline_point_bezier_quadratic")
#'
#' @examples
#' get_spline_point_bezier_quadratic(c(100, 100), c(100, 100), c(100, 100), 0.0)
#'
#' @export
get_spline_point_bezier_quadratic <- function(p1, c2, p3, t) {
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(c2)) abort(paste0('`c2` must be a numeric vector of length 2, not ', friendly_typeof(c2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_float(t)) abort(paste0('`t` must be a number, not ', friendly_typeof(t), '.'), call = NULL)
  get_spline_point_bezier_quadratic_(p1, c2, p3, t)
}

#' Get Spline Point Bezier Cubic
#'
#' Get (evaluate) spline point: Cubic Bezier.
#'
#' @param p1 A numeric vector of length 2.
#' @param c2 A numeric vector of length 2.
#' @param c3 A numeric vector of length 2.
#' @param p4 A numeric vector of length 2.
#' @param t A number.
#'
#' @return A numeric vector of length 2 (x, y): the point on the cubic Bezier curve at parameter `t` (0.0 to 1.0), with endpoints `p1` and `p4` and control points `c2` and `c3`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 GetSplinePointBezierCubic(Vector2 p1, Vector2 c2, Vector2 c3, Vector2 p4, float t);
#' ```
#'
#' @eval .family_seealso("get_spline_point_bezier_cubic")
#'
#' @examples
#' get_spline_point_bezier_cubic(c(100, 100), c(100, 100), c(100, 100), c(100, 100), 0.0)
#'
#' @export
get_spline_point_bezier_cubic <- function(p1, c2, c3, p4, t) {
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(c2)) abort(paste0('`c2` must be a numeric vector of length 2, not ', friendly_typeof(c2), '.'), call = NULL)
  if (!is_vector_2(c3)) abort(paste0('`c3` must be a numeric vector of length 2, not ', friendly_typeof(c3), '.'), call = NULL)
  if (!is_vector_2(p4)) abort(paste0('`p4` must be a numeric vector of length 2, not ', friendly_typeof(p4), '.'), call = NULL)
  if (!is_float(t)) abort(paste0('`t` must be a number, not ', friendly_typeof(t), '.'), call = NULL)
  get_spline_point_bezier_cubic_(p1, c2, c3, p4, t)
}

#' Check Collision Recs
#'
#' Check collision between two rectangles.
#'
#' @param rec1 A rectangle.
#' @param rec2 A rectangle.
#'
#' @return `TRUE` if `rec1` and `rec2` overlap, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionRecs(Rectangle rec1, Rectangle rec2);
#' ```
#'
#' @eval .family_seealso("check_collision_recs")
#'
#' @examples
#' check_collision_recs(rectangle(10, 10, 200, 100), rectangle(10, 10, 200, 100))
#'
#' @export
check_collision_recs <- function(rec1, rec2) {
  if (!is_rectangle(rec1)) abort(paste0('`rec1` must be a rectangle, not ', friendly_typeof(rec1), '.'), call = NULL)
  if (!is_rectangle(rec2)) abort(paste0('`rec2` must be a rectangle, not ', friendly_typeof(rec2), '.'), call = NULL)
  check_collision_recs_(rec1, rec2)
}

#' Check Collision Circles
#'
#' Check collision between two circles.
#'
#' @param center1 A numeric vector of length 2.
#' @param radius1 A number.
#' @param center2 A numeric vector of length 2.
#' @param radius2 A number.
#'
#' @return `TRUE` if the two circles (defined by `center1`/`radius1` and `center2`/`radius2`) overlap, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionCircles(Vector2 center1, float radius1, Vector2 center2, float radius2);
#' ```
#'
#' @eval .family_seealso("check_collision_circles")
#'
#' @examples
#' check_collision_circles(c(100, 100), 50.0, c(100, 100), 50.0)
#'
#' @export
check_collision_circles <- function(center1, radius1, center2, radius2) {
  if (!is_vector_2(center1)) abort(paste0('`center1` must be a numeric vector of length 2, not ', friendly_typeof(center1), '.'), call = NULL)
  if (!is_float(radius1)) abort(paste0('`radius1` must be a number, not ', friendly_typeof(radius1), '.'), call = NULL)
  if (!is_vector_2(center2)) abort(paste0('`center2` must be a numeric vector of length 2, not ', friendly_typeof(center2), '.'), call = NULL)
  if (!is_float(radius2)) abort(paste0('`radius2` must be a number, not ', friendly_typeof(radius2), '.'), call = NULL)
  check_collision_circles_(center1, radius1, center2, radius2)
}

#' Check Collision Circle Rec
#'
#' Check collision between circle and rectangle.
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param rec A rectangle.
#'
#' @return `TRUE` if the circle defined by `center` and `radius` overlaps `rec`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionCircleRec(Vector2 center, float radius, Rectangle rec);
#' ```
#'
#' @eval .family_seealso("check_collision_circle_rec")
#'
#' @examples
#' check_collision_circle_rec(c(100, 100), 50.0, rectangle(10, 10, 200, 100))
#'
#' @export
check_collision_circle_rec <- function(center, radius, rec) {
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  check_collision_circle_rec_(center, radius, rec)
}

#' Check Collision Circle Line
#'
#' Check if circle collides with a line created between two points \\[p1\\] and \\[p2\\].
#'
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#'
#' @return `TRUE` if the circle defined by `center` and `radius` intersects the line segment from `p1` to `p2`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionCircleLine(Vector2 center, float radius, Vector2 p1, Vector2 p2);
#' ```
#'
#' @eval .family_seealso("check_collision_circle_line")
#'
#' @examples
#' check_collision_circle_line(c(100, 100), 50.0, c(100, 100), c(100, 100))
#'
#' @export
check_collision_circle_line <- function(center, radius, p1, p2) {
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  check_collision_circle_line_(center, radius, p1, p2)
}

#' Check Collision Point Rec
#'
#' Check if point is inside rectangle.
#'
#' @param point A numeric vector of length 2.
#' @param rec A rectangle.
#'
#' @return `TRUE` if `point` is inside `rec`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionPointRec(Vector2 point, Rectangle rec);
#' ```
#'
#' @eval .family_seealso("check_collision_point_rec")
#'
#' @examples
#' check_collision_point_rec(c(100, 100), rectangle(10, 10, 200, 100))
#'
#' @export
check_collision_point_rec <- function(point, rec) {
  if (!is_vector_2(point)) abort(paste0('`point` must be a numeric vector of length 2, not ', friendly_typeof(point), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  check_collision_point_rec_(point, rec)
}

#' Check Collision Point Circle
#'
#' Check if point is inside circle.
#'
#' @param point A numeric vector of length 2.
#' @param center A numeric vector of length 2.
#' @param radius A number.
#'
#' @return `TRUE` if `point` is inside the circle defined by `center` and `radius`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionPointCircle(Vector2 point, Vector2 center, float radius);
#' ```
#'
#' @eval .family_seealso("check_collision_point_circle")
#'
#' @examples
#' check_collision_point_circle(c(100, 100), c(100, 100), 50.0)
#'
#' @export
check_collision_point_circle <- function(point, center, radius) {
  if (!is_vector_2(point)) abort(paste0('`point` must be a numeric vector of length 2, not ', friendly_typeof(point), '.'), call = NULL)
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  check_collision_point_circle_(point, center, radius)
}

#' Check Collision Point Triangle
#'
#' Check if point is inside a triangle.
#'
#' @param point A numeric vector of length 2.
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param p3 A numeric vector of length 2.
#'
#' @return `TRUE` if `point` is inside the triangle defined by `p1`, `p2`, and `p3`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionPointTriangle(Vector2 point, Vector2 p1, Vector2 p2, Vector2 p3);
#' ```
#'
#' @eval .family_seealso("check_collision_point_triangle")
#'
#' @examples
#' check_collision_point_triangle(c(100, 100), c(100, 100), c(100, 100), c(100, 100))
#'
#' @export
check_collision_point_triangle <- function(point, p1, p2, p3) {
  if (!is_vector_2(point)) abort(paste0('`point` must be a numeric vector of length 2, not ', friendly_typeof(point), '.'), call = NULL)
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_2(p3)) abort(paste0('`p3` must be a numeric vector of length 2, not ', friendly_typeof(p3), '.'), call = NULL)
  check_collision_point_triangle_(point, p1, p2, p3)
}

#' Check Collision Point Line
#'
#' Check if point belongs to line created between two points \\[p1\\] and \\[p2\\] with defined margin in pixels \\[threshold\\].
#'
#' @param point A numeric vector of length 2.
#' @param p1 A numeric vector of length 2.
#' @param p2 A numeric vector of length 2.
#' @param threshold An integer.
#'
#' @return `TRUE` if `point` lies within `threshold` pixels of the line segment from `p1` to `p2`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionPointLine(Vector2 point, Vector2 p1, Vector2 p2, int threshold);
#' ```
#'
#' @eval .family_seealso("check_collision_point_line")
#'
#' @examples
#' check_collision_point_line(c(100, 100), c(100, 100), c(100, 100), 0L)
#'
#' @export
check_collision_point_line <- function(point, p1, p2, threshold) {
  if (!is_vector_2(point)) abort(paste0('`point` must be a numeric vector of length 2, not ', friendly_typeof(point), '.'), call = NULL)
  if (!is_vector_2(p1)) abort(paste0('`p1` must be a numeric vector of length 2, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_2(p2)) abort(paste0('`p2` must be a numeric vector of length 2, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_int(threshold)) abort(paste0('`threshold` must be an integer, not ', friendly_typeof(threshold), '.'), call = NULL)
  check_collision_point_line_(point, p1, p2, threshold)
}

#' Get Collision Rec
#'
#' Get collision rectangle for two rectangles collision.
#'
#' @param rec1 A rectangle.
#' @param rec2 A rectangle.
#'
#' @return An object of class `rectangle` with fields `x`, `y`, `width`, and `height`: the intersection of `rec1` and `rec2`, or a zero-size rectangle if they do not overlap.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Rectangle GetCollisionRec(Rectangle rec1, Rectangle rec2);
#' ```
#'
#' @eval .family_seealso("get_collision_rec")
#'
#' @examples
#' get_collision_rec(rectangle(10, 10, 200, 100), rectangle(10, 10, 200, 100))
#'
#' @export
get_collision_rec <- function(rec1, rec2) {
  if (!is_rectangle(rec1)) abort(paste0('`rec1` must be a rectangle, not ', friendly_typeof(rec1), '.'), call = NULL)
  if (!is_rectangle(rec2)) abort(paste0('`rec2` must be a rectangle, not ', friendly_typeof(rec2), '.'), call = NULL)
  get_collision_rec_(rec1, rec2)
}

#' Load Image
#'
#' Load image from file into CPU memory (RAM).
#'
#' @param file_name A string.
#'
#' @return An object of class `image`: the image data from `file_name` loaded into CPU memory, or an image with no data if the file could not be loaded. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image LoadImage(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_image")
#'
#' @examples
#' img <- gen_image_color(64L, 64L, "coral")
#' png_file <- tempfile(fileext = ".png")
#' export_image(img, png_file)
#' unload_image(img)
#' img2 <- load_image(png_file)
#' unlink(png_file)
#' unload_image(img2)
#'
#' @export
load_image <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_image_(file_name)
}

#' Load Image Raw
#'
#' Load image from RAW file data.
#'
#' @param file_name A string.
#' @param width An integer.
#' @param height An integer.
#' @param format An integer.
#' @param header_size An integer.
#'
#' @return An object of class `image`: image data loaded from the raw binary file `file_name`, interpreted as `width` x `height` pixels in `format`, skipping `header_size` bytes at the start. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image LoadImageRaw(const char * fileName, int width, int height, int format, int headerSize);
#' ```
#'
#' @eval .family_seealso("load_image_raw")
#'
#' @examples
#' raw_file <- tempfile(fileext = ".raw")
#' writeBin(as.raw(rep(c(255L, 0L, 0L, 255L), 4L)), raw_file)  # 4 red RGBA pixels
#' img <- load_image_raw(raw_file, 2L, 2L, 7L, 0L)             # 7 = R8G8B8A8
#' unlink(raw_file)
#' unload_image(img)
#'
#' @export
load_image_raw <- function(file_name, width, height, format, header_size) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(format)) abort(paste0('`format` must be an integer, not ', friendly_typeof(format), '.'), call = NULL)
  if (!is_int(header_size)) abort(paste0('`header_size` must be an integer, not ', friendly_typeof(header_size), '.'), call = NULL)
  load_image_raw_(file_name, width, height, format, header_size)
}

#' Load Image From Texture
#'
#' Load image from GPU texture data.
#'
#' @param texture A texture.
#'
#' @return An object of class `image`: the pixel data of `texture` downloaded from GPU memory into CPU memory. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image LoadImageFromTexture(Texture2D texture);
#' ```
#'
#' @eval .family_seealso("load_image_from_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(32L, 32L, 8L, 8L, "white", "gray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   img2 <- load_image_from_texture(tex)
#'   unload_texture(tex)
#'   unload_image(img2)
#' })
#'
#' @export
load_image_from_texture <- function(texture) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  load_image_from_texture_(texture)
}

#' Load Image From Screen
#'
#' Load image from screen buffer (screenshot).
#'
#'
#' @return An object of class `image`: a snapshot of the current render framebuffer stored in CPU memory. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image LoadImageFromScreen(void);
#' ```
#'
#' @eval .family_seealso("load_image_from_screen")
#'
#' @examplesIf has_display()
#' with_window({
#'   begin_drawing()
#'   clear_background("navy")
#'   draw_text("Captured!", 60L, 100L, 24L, "white")
#'   end_drawing()
#'   load_image_from_screen()
#' })
#'
#' @export
load_image_from_screen <- function() {
  load_image_from_screen_()
}

#' Is Image Valid
#'
#' Check if an image is valid (data and parameters).
#'
#' @param image An image.
#'
#' @return `TRUE` if `image` has valid pixel data and parameters, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsImageValid(Image image);
#' ```
#'
#' @eval .family_seealso("is_image_valid")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' is_image_valid(img)
#' unload_image(img)
#'
#' @export
is_image_valid <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  is_image_valid_(image)
}

#' Unload Image
#'
#' Unload image from CPU memory (RAM).
#'
#' @param image An image.
#'
#' @return No return value, called for the side effect of freeing the memory used by `image`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadImage(Image image);
#' ```
#'
#' @eval .family_seealso("unload_image")
#'
#' @examples
#' img <- gen_image_color(64L, 64L, "coral")
#' unload_image(img)
#'
#' @export
unload_image <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  unload_image_(image)
}

#' Export Image
#'
#' Export image data to file, returns true on success.
#'
#' @param image An image.
#' @param file_name A string.
#'
#' @return `TRUE` if `image` data was written successfully to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportImage(Image image, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_image")
#'
#' @examples
#' img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
#' out <- tempfile(fileext = ".png")
#' export_image(img, out)
#' file.exists(out)
#' unlink(out)
#' unload_image(img)
#'
#' @export
export_image <- function(image, file_name) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_image_(image, file_name)
}

#' Export Image As Code
#'
#' Export image as code file defining an array of bytes, returns true on success.
#'
#' @param image An image.
#' @param file_name A string.
#'
#' @return `TRUE` if `image` was exported successfully as a C code header file (byte array) to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportImageAsCode(Image image, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_image_as_code")
#'
#' @examples
#' img <- gen_image_color(16L, 16L, "navy")
#' out <- tempfile(fileext = ".h")
#' export_image_as_code(img, out)
#' file.exists(out)
#' unlink(out)
#' unload_image(img)
#'
#' @export
export_image_as_code <- function(image, file_name) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_image_as_code_(image, file_name)
}

#' Gen Image Color
#'
#' Generate image: plain color.
#'
#' @param width An integer.
#' @param height An integer.
#' @param color A color.
#'
#' @return An object of class `image`: a solid-color image of `width` x `height` pixels filled with `color`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageColor(int width, int height, Color color);
#' ```
#'
#' @eval .family_seealso("gen_image_color")
#'
#' @examples
#' img <- gen_image_color(800L, 450L, "red")
#' img
#' unload_image(img)
#'
#' @export
gen_image_color <- function(width, height, color) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  gen_image_color_(width, height, color)
}

#' Gen Image Gradient Linear
#'
#' Generate image: linear gradient, direction in degrees \\[0..360\\], 0=Vertical gradient.
#'
#' @param width An integer.
#' @param height An integer.
#' @param direction An integer.
#' @param start A color.
#' @param end A color.
#'
#' @return An object of class `image`: a procedural image with a linear gradient from `start` to `end`, in the direction given by `direction` in degrees (0 = vertical). Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageGradientLinear(int width, int height, int direction, Color start, Color end);
#' ```
#'
#' @eval .family_seealso("gen_image_gradient_linear")
#'
#' @examples
#' img <- gen_image_gradient_linear(800L, 450L, 0L, "red", "blue")
#' img
#' unload_image(img)
#'
#' @export
gen_image_gradient_linear <- function(width, height, direction, start, end) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(direction)) abort(paste0('`direction` must be an integer, not ', friendly_typeof(direction), '.'), call = NULL)
  if (!is_color(start)) abort(paste0('`start` must be a color, not ', friendly_typeof(start), '.'), call = NULL)
  if (!is_color(end)) abort(paste0('`end` must be a color, not ', friendly_typeof(end), '.'), call = NULL)
  gen_image_gradient_linear_(width, height, direction, start, end)
}

#' Gen Image Gradient Radial
#'
#' Generate image: radial gradient.
#'
#' @param width An integer.
#' @param height An integer.
#' @param density A number.
#' @param inner A color.
#' @param outer A color.
#'
#' @return An object of class `image`: a procedural image with a radial gradient from `inner` at the center to `outer` at the edge, controlled by `density`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageGradientRadial(int width, int height, float density, Color inner, Color outer);
#' ```
#'
#' @eval .family_seealso("gen_image_gradient_radial")
#'
#' @examples
#' img <- gen_image_gradient_radial(800L, 450L, 0.0, "red", "blue")
#' img
#' unload_image(img)
#'
#' @export
gen_image_gradient_radial <- function(width, height, density, inner, outer) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_float(density)) abort(paste0('`density` must be a number, not ', friendly_typeof(density), '.'), call = NULL)
  if (!is_color(inner)) abort(paste0('`inner` must be a color, not ', friendly_typeof(inner), '.'), call = NULL)
  if (!is_color(outer)) abort(paste0('`outer` must be a color, not ', friendly_typeof(outer), '.'), call = NULL)
  gen_image_gradient_radial_(width, height, density, inner, outer)
}

#' Gen Image Gradient Square
#'
#' Generate image: square gradient.
#'
#' @param width An integer.
#' @param height An integer.
#' @param density A number.
#' @param inner A color.
#' @param outer A color.
#'
#' @return An object of class `image`: a procedural image with a square gradient from `inner` at the center to `outer` at the edge, controlled by `density`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageGradientSquare(int width, int height, float density, Color inner, Color outer);
#' ```
#'
#' @eval .family_seealso("gen_image_gradient_square")
#'
#' @examples
#' img <- gen_image_gradient_square(800L, 450L, 0.0, "red", "blue")
#' img
#' unload_image(img)
#'
#' @export
gen_image_gradient_square <- function(width, height, density, inner, outer) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_float(density)) abort(paste0('`density` must be a number, not ', friendly_typeof(density), '.'), call = NULL)
  if (!is_color(inner)) abort(paste0('`inner` must be a color, not ', friendly_typeof(inner), '.'), call = NULL)
  if (!is_color(outer)) abort(paste0('`outer` must be a color, not ', friendly_typeof(outer), '.'), call = NULL)
  gen_image_gradient_square_(width, height, density, inner, outer)
}

#' Gen Image Checked
#'
#' Generate image: checked.
#'
#' @param width An integer.
#' @param height An integer.
#' @param checks_x An integer.
#' @param checks_y An integer.
#' @param col1 A color.
#' @param col2 A color.
#'
#' @return An object of class `image`: a procedural checkerboard image with `checks_x` x `checks_y` squares alternating between `col1` and `col2`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageChecked(int width, int height, int checksX, int checksY, Color col1, Color col2);
#' ```
#'
#' @eval .family_seealso("gen_image_checked")
#'
#' @examples
#' img <- gen_image_checked(800L, 450L, 40L, 40L, "red", "white")
#' img
#' unload_image(img)
#'
#' @export
gen_image_checked <- function(width, height, checks_x, checks_y, col1, col2) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(checks_x)) abort(paste0('`checks_x` must be an integer, not ', friendly_typeof(checks_x), '.'), call = NULL)
  if (checks_x <= 0) abort('`checks_x` must be positive.', call = NULL)
  if (!is_int(checks_y)) abort(paste0('`checks_y` must be an integer, not ', friendly_typeof(checks_y), '.'), call = NULL)
  if (checks_y <= 0) abort('`checks_y` must be positive.', call = NULL)
  if (!is_color(col1)) abort(paste0('`col1` must be a color, not ', friendly_typeof(col1), '.'), call = NULL)
  if (!is_color(col2)) abort(paste0('`col2` must be a color, not ', friendly_typeof(col2), '.'), call = NULL)
  gen_image_checked_(width, height, checks_x, checks_y, col1, col2)
}

#' Gen Image White Noise
#'
#' Generate image: white noise.
#'
#' @param width An integer.
#' @param height An integer.
#' @param factor A number.
#'
#' @return An object of class `image`: a procedural white noise image of `width` x `height` pixels; `factor` (0.0 to 1.0) controls the threshold between white and black pixels. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageWhiteNoise(int width, int height, float factor);
#' ```
#'
#' @eval .family_seealso("gen_image_white_noise")
#'
#' @examples
#' img <- gen_image_white_noise(800L, 450L, 0.5)
#' img
#' unload_image(img)
#'
#' @export
gen_image_white_noise <- function(width, height, factor) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_float(factor)) abort(paste0('`factor` must be a number, not ', friendly_typeof(factor), '.'), call = NULL)
  gen_image_white_noise_(width, height, factor)
}

#' Gen Image Perlin Noise
#'
#' Generate image: perlin noise.
#'
#' @param width An integer.
#' @param height An integer.
#' @param offset_x An integer.
#' @param offset_y An integer.
#' @param scale A number.
#'
#' @return An object of class `image`: a procedural Perlin noise image; `offset_x` and `offset_y` scroll the noise, and `scale` controls the frequency. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImagePerlinNoise(int width, int height, int offsetX, int offsetY, float scale);
#' ```
#'
#' @eval .family_seealso("gen_image_perlin_noise")
#'
#' @examples
#' img <- gen_image_perlin_noise(800L, 450L, 0L, 0L, 1.0)
#' img
#' unload_image(img)
#'
#' @export
gen_image_perlin_noise <- function(width, height, offset_x, offset_y, scale) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(offset_x)) abort(paste0('`offset_x` must be an integer, not ', friendly_typeof(offset_x), '.'), call = NULL)
  if (!is_int(offset_y)) abort(paste0('`offset_y` must be an integer, not ', friendly_typeof(offset_y), '.'), call = NULL)
  if (!is_float(scale)) abort(paste0('`scale` must be a number, not ', friendly_typeof(scale), '.'), call = NULL)
  gen_image_perlin_noise_(width, height, offset_x, offset_y, scale)
}

#' Gen Image Cellular
#'
#' Generate image: cellular algorithm, bigger tileSize means bigger cells.
#'
#' @param width An integer.
#' @param height An integer.
#' @param tile_size An integer.
#'
#' @return An object of class `image`: a procedural image generated using the cellular algorithm, with cells of approximately `tile_size` pixels. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageCellular(int width, int height, int tileSize);
#' ```
#'
#' @eval .family_seealso("gen_image_cellular")
#'
#' @examples
#' img <- gen_image_cellular(800L, 450L, 32L)
#' img
#' unload_image(img)
#'
#' @export
gen_image_cellular <- function(width, height, tile_size) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(tile_size)) abort(paste0('`tile_size` must be an integer, not ', friendly_typeof(tile_size), '.'), call = NULL)
  gen_image_cellular_(width, height, tile_size)
}

#' Gen Image Text
#'
#' Generate image: grayscale image from text data.
#'
#' @param width An integer.
#' @param height An integer.
#' @param text A string.
#'
#' @return An object of class `image`: a grayscale image of `width` x `height` pixels generated by tiling the UTF-8 `text` string. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image GenImageText(int width, int height, const char * text);
#' ```
#'
#' @eval .family_seealso("gen_image_text")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_text(200L, 50L, "Hello!")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture(tex, 20L, 20L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
gen_image_text <- function(width, height, text) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gen_image_text_(width, height, text)
}

#' Image Copy
#'
#' Create an image duplicate (useful for transformations).
#'
#' @param image An image.
#'
#' @return An object of class `image`: an independent copy of `image` stored in CPU memory. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image ImageCopy(Image image);
#' ```
#'
#' @eval .family_seealso("image_copy")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' new <- image_copy(img)
#' new
#' unload_image(new)
#' unload_image(img)
#'
#' @export
image_copy <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_copy_(image)
}

#' Image From Image
#'
#' Create an image from another image piece.
#'
#' @param image An image.
#' @param rec A rectangle.
#'
#' @return An object of class `image`: a new image containing the rectangular region `rec` of `image`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image ImageFromImage(Image image, Rectangle rec);
#' ```
#'
#' @eval .family_seealso("image_from_image")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' new <- image_from_image(img, rectangle(10, 10, 100, 50))
#' new
#' unload_image(new)
#' unload_image(img)
#'
#' @export
image_from_image <- function(image, rec) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  image_from_image_(image, rec)
}

#' Image From Channel
#'
#' Create an image from a selected channel of another image (GRAYSCALE).
#'
#' @param image An image.
#' @param selected_channel An integer.
#'
#' @return An object of class `image`: a new GRAYSCALE image containing only the channel selected by `selected_channel` from `image`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image ImageFromChannel(Image image, int selectedChannel);
#' ```
#'
#' @eval .family_seealso("image_from_channel")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' new <- image_from_channel(img, 0L)
#' new
#' unload_image(new)
#' unload_image(img)
#'
#' @export
image_from_channel <- function(image, selected_channel) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(selected_channel)) abort(paste0('`selected_channel` must be an integer, not ', friendly_typeof(selected_channel), '.'), call = NULL)
  image_from_channel_(image, selected_channel)
}

#' Image Text
#'
#' Create an image from text (default font).
#'
#' @param text A string.
#' @param font_size An integer.
#' @param color A color.
#'
#' @return An object of class `image`: a new image with `text` rendered using the default font at `font_size` in `color`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image ImageText(const char * text, int fontSize, Color color);
#' ```
#'
#' @eval .family_seealso("image_text")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- image_text("Hello", 20L, "darkblue")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture(tex, 20L, 20L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
image_text <- function(text, font_size, color) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(font_size)) abort(paste0('`font_size` must be an integer, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_text_(text, font_size, color)
}

#' Image Text Ex
#'
#' Create an image from text (custom sprite font).
#'
#' @param font A font.
#' @param text A string.
#' @param font_size A number.
#' @param spacing A number.
#' @param tint A color.
#'
#' @return An object of class `image`: a new image with `text` rendered using `font` at `font_size` and `spacing`, tinted by `tint`. Free it with [unload_image()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Image ImageTextEx(Font font, const char * text, float fontSize, float spacing, Color tint);
#' ```
#'
#' @eval .family_seealso("image_text_ex")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- image_text_ex(get_font_default(), "Hello!", 24.0, 1.0, "darkblue")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture(tex, 20L, 20L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
image_text_ex <- function(font, text, font_size, spacing, tint) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_float(font_size)) abort(paste0('`font_size` must be a number, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  image_text_ex_(font, text, font_size, spacing, tint)
}

#' Image Format
#'
#' Convert image data to desired format.
#'
#' @param image An image.
#' @param new_format An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @details The formats are: 1 (gray), 2 (gray and alpha), 3 (R5G6B5), 4 (R8G8B8), 5 (R5G5B5A1), 6 (R4G4B4A4), 7 (R8G8B8A8, the format of generated images), 8 (R32), 9 (R32G32B32), 10 (R32G32B32A32), 11 (R16), 12 (R16G16B16) and 13 (R16G16B16A16).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageFormat(Image * image, int newFormat);
#' ```
#'
#' @eval .family_seealso("image_format")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_format(img, 1L)  # Gray
#' img
#' unload_image(img)
#'
#' @export
image_format <- function(image, new_format) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(new_format)) abort(paste0('`new_format` must be an integer, not ', friendly_typeof(new_format), '.'), call = NULL)
  image_format_(image, new_format)
  invisible(image)
}

#' Image To Pot
#'
#' Convert image to POT (power-of-two).
#'
#' @param image An image.
#' @param fill A color.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageToPOT(Image * image, Color fill);
#' ```
#'
#' @eval .family_seealso("image_to_pot")
#'
#' @examples
#' img <- gen_image_color(200L, 100L, "steelblue")
#' image_to_pot(img, "gold")  # 256 x 128
#' img
#' unload_image(img)
#'
#' @export
image_to_pot <- function(image, fill) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_color(fill)) abort(paste0('`fill` must be a color, not ', friendly_typeof(fill), '.'), call = NULL)
  image_to_pot_(image, fill)
  invisible(image)
}

#' Image Crop
#'
#' Crop an image to a defined rectangle.
#'
#' @param image An image.
#' @param crop A rectangle.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageCrop(Image * image, Rectangle crop);
#' ```
#'
#' @eval .family_seealso("image_crop")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_crop(img, rectangle(25, 25, 100, 50))
#' img
#' unload_image(img)
#'
#' @export
image_crop <- function(image, crop) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_rectangle(crop)) abort(paste0('`crop` must be a rectangle, not ', friendly_typeof(crop), '.'), call = NULL)
  image_crop_(image, crop)
  invisible(image)
}

#' Image Alpha Crop
#'
#' Crop image depending on alpha value.
#'
#' @param image An image.
#' @param threshold A number.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageAlphaCrop(Image * image, float threshold);
#' ```
#'
#' @eval .family_seealso("image_alpha_crop")
#'
#' @examples
#' img <- gen_image_gradient_radial(200L, 200L, 0.2, "tomato", color(0, 0, 0, 0))
#' image_alpha_crop(img, 0.5)
#' img
#' unload_image(img)
#'
#' @export
image_alpha_crop <- function(image, threshold) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_float(threshold)) abort(paste0('`threshold` must be a number, not ', friendly_typeof(threshold), '.'), call = NULL)
  image_alpha_crop_(image, threshold)
  invisible(image)
}

#' Image Alpha Clear
#'
#' Clear alpha channel to desired color.
#'
#' @param image An image.
#' @param color A color.
#' @param threshold A number.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageAlphaClear(Image * image, Color color, float threshold);
#' ```
#'
#' @eval .family_seealso("image_alpha_clear")
#'
#' @examples
#' img <- gen_image_gradient_radial(200L, 200L, 0.2, "tomato", color(0, 0, 0, 0))
#' image_alpha_clear(img, "gold", 0.5)
#' img
#' unload_image(img)
#'
#' @export
image_alpha_clear <- function(image, color, threshold) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_float(threshold)) abort(paste0('`threshold` must be a number, not ', friendly_typeof(threshold), '.'), call = NULL)
  image_alpha_clear_(image, color, threshold)
  invisible(image)
}

#' Image Alpha Mask
#'
#' Apply alpha mask to image.
#'
#' @param image An image.
#' @param alpha_mask An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageAlphaMask(Image * image, Image alphaMask);
#' ```
#'
#' @eval .family_seealso("image_alpha_mask")
#'
#' @examples
#' img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
#' mask <- gen_image_gradient_radial(200L, 200L, 0, "white", "black")
#' image_alpha_mask(img, mask)
#' unload_image(mask)
#' img
#' unload_image(img)
#'
#' @export
image_alpha_mask <- function(image, alpha_mask) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_image(alpha_mask)) abort(paste0('`alpha_mask` must be an image, not ', friendly_typeof(alpha_mask), '.'), call = NULL)
  image_alpha_mask_(image, alpha_mask)
  invisible(image)
}

#' Image Alpha Premultiply
#'
#' Premultiply alpha channel.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageAlphaPremultiply(Image * image);
#' ```
#'
#' @eval .family_seealso("image_alpha_premultiply")
#'
#' @examples
#' img <- gen_image_gradient_radial(200L, 200L, 0.2, "tomato", color(0, 0, 0, 0))
#' image_alpha_premultiply(img)
#' img
#' unload_image(img)
#'
#' @export
image_alpha_premultiply <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_alpha_premultiply_(image)
  invisible(image)
}

#' Image Blur Gaussian
#'
#' Apply Gaussian blur using a box blur approximation.
#'
#' @param image An image.
#' @param blur_size An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageBlurGaussian(Image * image, int blurSize);
#' ```
#'
#' @eval .family_seealso("image_blur_gaussian")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_blur_gaussian(img, 10L)
#' img
#' unload_image(img)
#'
#' @export
image_blur_gaussian <- function(image, blur_size) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(blur_size)) abort(paste0('`blur_size` must be an integer, not ', friendly_typeof(blur_size), '.'), call = NULL)
  image_blur_gaussian_(image, blur_size)
  invisible(image)
}

#' Image Resize
#'
#' Resize image (Bicubic scaling algorithm).
#'
#' @param image An image.
#' @param new_width An integer.
#' @param new_height An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageResize(Image * image, int newWidth, int newHeight);
#' ```
#'
#' @eval .family_seealso("image_resize")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_resize(img, 300L, 100L)
#' img
#' unload_image(img)
#'
#' @export
image_resize <- function(image, new_width, new_height) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(new_width)) abort(paste0('`new_width` must be an integer, not ', friendly_typeof(new_width), '.'), call = NULL)
  if (!is_int(new_height)) abort(paste0('`new_height` must be an integer, not ', friendly_typeof(new_height), '.'), call = NULL)
  image_resize_(image, new_width, new_height)
  invisible(image)
}

#' Image Resize Nn
#'
#' Resize image (Nearest-Neighbor scaling algorithm).
#'
#' @param image An image.
#' @param new_width An integer.
#' @param new_height An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageResizeNN(Image * image, int newWidth, int newHeight);
#' ```
#'
#' @eval .family_seealso("image_resize_nn")
#'
#' @examples
#' img <- gen_image_checked(4L, 4L, 1L, 1L, "steelblue", "gold")
#' image_resize_nn(img, 200L, 200L)
#' img
#' unload_image(img)
#'
#' @export
image_resize_nn <- function(image, new_width, new_height) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(new_width)) abort(paste0('`new_width` must be an integer, not ', friendly_typeof(new_width), '.'), call = NULL)
  if (!is_int(new_height)) abort(paste0('`new_height` must be an integer, not ', friendly_typeof(new_height), '.'), call = NULL)
  image_resize_nn_(image, new_width, new_height)
  invisible(image)
}

#' Image Resize Canvas
#'
#' Resize canvas and fill with color.
#'
#' @param image An image.
#' @param new_width An integer.
#' @param new_height An integer.
#' @param offset_x An integer.
#' @param offset_y An integer.
#' @param fill A color.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageResizeCanvas(Image * image, int newWidth, int newHeight, int offsetX, int offsetY, Color fill);
#' ```
#'
#' @eval .family_seealso("image_resize_canvas")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_resize_canvas(img, 300L, 300L, 50L, 50L, "gray")
#' img
#' unload_image(img)
#'
#' @export
image_resize_canvas <- function(image, new_width, new_height, offset_x, offset_y, fill) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(new_width)) abort(paste0('`new_width` must be an integer, not ', friendly_typeof(new_width), '.'), call = NULL)
  if (!is_int(new_height)) abort(paste0('`new_height` must be an integer, not ', friendly_typeof(new_height), '.'), call = NULL)
  if (!is_int(offset_x)) abort(paste0('`offset_x` must be an integer, not ', friendly_typeof(offset_x), '.'), call = NULL)
  if (!is_int(offset_y)) abort(paste0('`offset_y` must be an integer, not ', friendly_typeof(offset_y), '.'), call = NULL)
  if (!is_color(fill)) abort(paste0('`fill` must be a color, not ', friendly_typeof(fill), '.'), call = NULL)
  image_resize_canvas_(image, new_width, new_height, offset_x, offset_y, fill)
  invisible(image)
}

#' Image Mipmaps
#'
#' Compute all mipmap levels for a provided image.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageMipmaps(Image * image);
#' ```
#'
#' @eval .family_seealso("image_mipmaps")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_mipmaps(img)
#' img
#' unload_image(img)
#'
#' @export
image_mipmaps <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_mipmaps_(image)
  invisible(image)
}

#' Image Dither
#'
#' Dither image data to 16bpp or lower (Floyd-Steinberg dithering).
#'
#' @param image An image.
#' @param r_bpp An integer.
#' @param g_bpp An integer.
#' @param b_bpp An integer.
#' @param a_bpp An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @details The numbers of bits per channel must be 5, 6, 5 and 0, or 5, 5, 5 and 1, or 4, 4, 4 and 4.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDither(Image * image, int rBpp, int gBpp, int bBpp, int aBpp);
#' ```
#'
#' @eval .family_seealso("image_dither")
#'
#' @examples
#' img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
#' image_dither(img, 4L, 4L, 4L, 4L)
#' img
#' unload_image(img)
#'
#' @export
image_dither <- function(image, r_bpp, g_bpp, b_bpp, a_bpp) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(r_bpp)) abort(paste0('`r_bpp` must be an integer, not ', friendly_typeof(r_bpp), '.'), call = NULL)
  if (!is_int(g_bpp)) abort(paste0('`g_bpp` must be an integer, not ', friendly_typeof(g_bpp), '.'), call = NULL)
  if (!is_int(b_bpp)) abort(paste0('`b_bpp` must be an integer, not ', friendly_typeof(b_bpp), '.'), call = NULL)
  if (!is_int(a_bpp)) abort(paste0('`a_bpp` must be an integer, not ', friendly_typeof(a_bpp), '.'), call = NULL)
  image_dither_(image, r_bpp, g_bpp, b_bpp, a_bpp)
  invisible(image)
}

#' Image Flip Vertical
#'
#' Flip image vertically.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageFlipVertical(Image * image);
#' ```
#'
#' @eval .family_seealso("image_flip_vertical")
#'
#' @examples
#' img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
#' image_flip_vertical(img)
#' img
#' unload_image(img)
#'
#' @export
image_flip_vertical <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_flip_vertical_(image)
  invisible(image)
}

#' Image Flip Horizontal
#'
#' Flip image horizontally.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageFlipHorizontal(Image * image);
#' ```
#'
#' @eval .family_seealso("image_flip_horizontal")
#'
#' @examples
#' img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
#' image_flip_horizontal(img)
#' img
#' unload_image(img)
#'
#' @export
image_flip_horizontal <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_flip_horizontal_(image)
  invisible(image)
}

#' Image Rotate
#'
#' Rotate image by input angle in degrees (-359 to 359).
#'
#' @param image An image.
#' @param degrees An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageRotate(Image * image, int degrees);
#' ```
#'
#' @eval .family_seealso("image_rotate")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_rotate(img, 30L)
#' img
#' unload_image(img)
#'
#' @export
image_rotate <- function(image, degrees) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(degrees)) abort(paste0('`degrees` must be an integer, not ', friendly_typeof(degrees), '.'), call = NULL)
  image_rotate_(image, degrees)
  invisible(image)
}

#' Image Rotate Cw
#'
#' Rotate image clockwise 90deg.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageRotateCW(Image * image);
#' ```
#'
#' @eval .family_seealso("image_rotate_cw")
#'
#' @examples
#' img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
#' image_rotate_cw(img)
#' img
#' unload_image(img)
#'
#' @export
image_rotate_cw <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_rotate_cw_(image)
  invisible(image)
}

#' Image Rotate Ccw
#'
#' Rotate image counter-clockwise 90deg.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageRotateCCW(Image * image);
#' ```
#'
#' @eval .family_seealso("image_rotate_ccw")
#'
#' @examples
#' img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
#' image_rotate_ccw(img)
#' img
#' unload_image(img)
#'
#' @export
image_rotate_ccw <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_rotate_ccw_(image)
  invisible(image)
}

#' Image Color Tint
#'
#' Modify image color: tint.
#'
#' @param image An image.
#' @param color A color.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageColorTint(Image * image, Color color);
#' ```
#'
#' @eval .family_seealso("image_color_tint")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_color_tint(img, "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_color_tint <- function(image, color) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_color_tint_(image, color)
  invisible(image)
}

#' Image Color Invert
#'
#' Modify image color: invert.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageColorInvert(Image * image);
#' ```
#'
#' @eval .family_seealso("image_color_invert")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_color_invert(img)
#' img
#' unload_image(img)
#'
#' @export
image_color_invert <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_color_invert_(image)
  invisible(image)
}

#' Image Color Grayscale
#'
#' Modify image color: grayscale.
#'
#' @param image An image.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageColorGrayscale(Image * image);
#' ```
#'
#' @eval .family_seealso("image_color_grayscale")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_color_grayscale(img)
#' img
#' unload_image(img)
#'
#' @export
image_color_grayscale <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  image_color_grayscale_(image)
  invisible(image)
}

#' Image Color Contrast
#'
#' Modify image color: contrast (-100 to 100).
#'
#' @param image An image.
#' @param contrast An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageColorContrast(Image * image, int contrast);
#' ```
#'
#' @eval .family_seealso("image_color_contrast")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_color_contrast(img, -50L)
#' img
#' unload_image(img)
#'
#' @export
image_color_contrast <- function(image, contrast) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(contrast)) abort(paste0('`contrast` must be an integer, not ', friendly_typeof(contrast), '.'), call = NULL)
  image_color_contrast_(image, contrast)
  invisible(image)
}

#' Image Color Brightness
#'
#' Modify image color: brightness (-255 to 255).
#'
#' @param image An image.
#' @param brightness An integer.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageColorBrightness(Image * image, int brightness);
#' ```
#'
#' @eval .family_seealso("image_color_brightness")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_color_brightness(img, 50L)
#' img
#' unload_image(img)
#'
#' @export
image_color_brightness <- function(image, brightness) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(brightness)) abort(paste0('`brightness` must be an integer, not ', friendly_typeof(brightness), '.'), call = NULL)
  image_color_brightness_(image, brightness)
  invisible(image)
}

#' Image Color Replace
#'
#' Modify image color: replace color.
#'
#' @param image An image.
#' @param color A color.
#' @param replace A color.
#'
#' @return `image`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageColorReplace(Image * image, Color color, Color replace);
#' ```
#'
#' @eval .family_seealso("image_color_replace")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_color_replace(img, "gold", "white")
#' img
#' unload_image(img)
#'
#' @export
image_color_replace <- function(image, color, replace) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_color(replace)) abort(paste0('`replace` must be a color, not ', friendly_typeof(replace), '.'), call = NULL)
  image_color_replace_(image, color, replace)
  invisible(image)
}

#' Get Image Alpha Border
#'
#' Get image alpha border rectangle.
#'
#' @param image An image.
#' @param threshold A number.
#'
#' @return An object of class `rectangle` with fields `x`, `y`, `width`, and `height`: the smallest rectangle containing all pixels with alpha above `threshold` (range 0.0 to 1.0).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Rectangle GetImageAlphaBorder(Image image, float threshold);
#' ```
#'
#' @eval .family_seealso("get_image_alpha_border")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' get_image_alpha_border(img, 0.0)
#' unload_image(img)
#'
#' @export
get_image_alpha_border <- function(image, threshold) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_float(threshold)) abort(paste0('`threshold` must be a number, not ', friendly_typeof(threshold), '.'), call = NULL)
  get_image_alpha_border_(image, threshold)
}

#' Get Image Color
#'
#' Get image pixel color at (x, y) position.
#'
#' @param image An image.
#' @param x An integer.
#' @param y An integer.
#'
#' @return A color (an object of class `color`): the RGBA color of the pixel at column `x` and row `y` of `image`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color GetImageColor(Image image, int x, int y);
#' ```
#'
#' @eval .family_seealso("get_image_color")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' get_image_color(img, 100L, 100L)
#' unload_image(img)
#'
#' @export
get_image_color <- function(image, x, y) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_int(x)) abort(paste0('`x` must be an integer, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_int(y)) abort(paste0('`y` must be an integer, not ', friendly_typeof(y), '.'), call = NULL)
  get_image_color_(image, x, y)
}

#' Image Clear Background
#'
#' Clear image background with provided color.
#'
#' @param dst An image.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageClearBackground(Image * dst, Color color);
#' ```
#'
#' @eval .family_seealso("image_clear_background")
#'
#' @examples
#' img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
#' image_clear_background(img, "white")
#' img
#' unload_image(img)
#'
#' @export
image_clear_background <- function(dst, color) {
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_clear_background_(dst, color)
  invisible(dst)
}

#' Image Draw Pixel
#'
#' Draw pixel within an image.
#'
#' @param dst An image.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawPixel(Image * dst, int posX, int posY, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_pixel")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_pixel(img, seq(10L, 190L, 5L), 100L, "red")  # Several pixels
#' img
#' unload_image(img)
#'
#' @export
image_draw_pixel <- function(dst, pos_x, pos_y, color) {
  lens <- c(length(pos_x), length(pos_y), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_pixel_vectorized_(dst, pos_x, pos_y, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_pixel_(dst, pos_x, pos_y, color)
  invisible(dst)
}

#' Image Draw Pixel V
#'
#' Draw pixel within an image (Vector version).
#'
#' @param dst An image.
#' @param position A numeric vector of length 2.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawPixelV(Image * dst, Vector2 position, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_pixel_v")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_pixel_v(img, c(100, 100), "red")
#' img
#' unload_image(img)
#'
#' @export
image_draw_pixel_v <- function(dst, position, color) {
  lens <- c(.vec_len(position), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    position <- .vec_recycle(position, n, 2)
    color <- .color_recycle(color, n)
    image_draw_pixel_v_vectorized_(dst, position, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_pixel_v_(dst, position, color)
  invisible(dst)
}

#' Image Draw Line
#'
#' Draw line within an image.
#'
#' @param dst An image.
#' @param start_pos_x An integer.
#' @param start_pos_y An integer.
#' @param end_pos_x An integer.
#' @param end_pos_y An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawLine(Image * dst, int startPosX, int startPosY, int endPosX, int endPosY, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_line")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_line(img, 10L, 10L, 190L, 100L, "red")
#' img
#' unload_image(img)
#'
#' @export
image_draw_line <- function(dst, start_pos_x, start_pos_y, end_pos_x, end_pos_y, color) {
  lens <- c(length(start_pos_x), length(start_pos_y), length(end_pos_x), length(end_pos_y), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    start_pos_x <- rep(start_pos_x, length.out = n)
    start_pos_y <- rep(start_pos_y, length.out = n)
    end_pos_x <- rep(end_pos_x, length.out = n)
    end_pos_y <- rep(end_pos_y, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_line_vectorized_(dst, start_pos_x, start_pos_y, end_pos_x, end_pos_y, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_int(start_pos_x)) abort(paste0('`start_pos_x` must be an integer, not ', friendly_typeof(start_pos_x), '.'), call = NULL)
  if (!is_int(start_pos_y)) abort(paste0('`start_pos_y` must be an integer, not ', friendly_typeof(start_pos_y), '.'), call = NULL)
  if (!is_int(end_pos_x)) abort(paste0('`end_pos_x` must be an integer, not ', friendly_typeof(end_pos_x), '.'), call = NULL)
  if (!is_int(end_pos_y)) abort(paste0('`end_pos_y` must be an integer, not ', friendly_typeof(end_pos_y), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_line_(dst, start_pos_x, start_pos_y, end_pos_x, end_pos_y, color)
  invisible(dst)
}

#' Image Draw Line V
#'
#' Draw line within an image (Vector version).
#'
#' @param dst An image.
#' @param start A numeric vector of length 2.
#' @param end A numeric vector of length 2.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawLineV(Image * dst, Vector2 start, Vector2 end, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_line_v")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_line_v(img, c(10, 10), c(190, 100), "red")
#' img
#' unload_image(img)
#'
#' @export
image_draw_line_v <- function(dst, start, end, color) {
  lens <- c(.vec_len(start), .vec_len(end), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    start <- .vec_recycle(start, n, 2)
    end <- .vec_recycle(end, n, 2)
    color <- .color_recycle(color, n)
    image_draw_line_v_vectorized_(dst, start, end, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(start)) abort(paste0('`start` must be a numeric vector of length 2, not ', friendly_typeof(start), '.'), call = NULL)
  if (!is_vector_2(end)) abort(paste0('`end` must be a numeric vector of length 2, not ', friendly_typeof(end), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_line_v_(dst, start, end, color)
  invisible(dst)
}

#' Image Draw Line Ex
#'
#' Draw a line defining thickness within an image.
#'
#' @param dst An image.
#' @param start A numeric vector of length 2.
#' @param end A numeric vector of length 2.
#' @param thick An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawLineEx(Image * dst, Vector2 start, Vector2 end, int thick, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_line_ex")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_line_ex(img, c(10, 10), c(190, 190), 5L, "red")
#' img
#' unload_image(img)
#'
#' @export
image_draw_line_ex <- function(dst, start, end, thick, color) {
  lens <- c(.vec_len(start), .vec_len(end), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    start <- .vec_recycle(start, n, 2)
    end <- .vec_recycle(end, n, 2)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_line_ex_vectorized_(dst, start, end, thick, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(start)) abort(paste0('`start` must be a numeric vector of length 2, not ', friendly_typeof(start), '.'), call = NULL)
  if (!is_vector_2(end)) abort(paste0('`end` must be a numeric vector of length 2, not ', friendly_typeof(end), '.'), call = NULL)
  if (!is_int(thick)) abort(paste0('`thick` must be an integer, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_line_ex_(dst, start, end, thick, color)
  invisible(dst)
}

#' Image Draw Triangle
#'
#' Draw triangle within an image.
#'
#' @param dst An image.
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawTriangle(Image * dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_triangle")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' # Vertices in counter-clockwise order
#' image_draw_triangle(img, c(100, 10), c(10, 190), c(190, 190), "blue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_triangle <- function(dst, v1, v2, v3, color) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    color <- .color_recycle(color, n)
    image_draw_triangle_vectorized_(dst, v1, v2, v3, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_triangle_(dst, v1, v2, v3, color)
  invisible(dst)
}

#' Image Draw Triangle Gradient
#'
#' Draw triangle with interpolated colors within an image.
#'
#' @param dst An image.
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param c1 A color.
#' @param c2 A color.
#' @param c3 A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawTriangleGradient(Image * dst, Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3);
#' ```
#'
#' @eval .family_seealso("image_draw_triangle_gradient")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_triangle_gradient(
#'   img, c(100, 10), c(10, 190), c(190, 190), "tomato", "gold", "steelblue"
#' )
#' img
#' unload_image(img)
#'
#' @export
image_draw_triangle_gradient <- function(dst, v1, v2, v3, c1, c2, c3) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(c1), .color_len(c2), .color_len(c3))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    c1 <- .color_recycle(c1, n)
    c2 <- .color_recycle(c2, n)
    c3 <- .color_recycle(c3, n)
    image_draw_triangle_gradient_vectorized_(dst, v1, v2, v3, c1, c2, c3)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(c1)) abort(paste0('`c1` must be a color, not ', friendly_typeof(c1), '.'), call = NULL)
  if (!is_color(c2)) abort(paste0('`c2` must be a color, not ', friendly_typeof(c2), '.'), call = NULL)
  if (!is_color(c3)) abort(paste0('`c3` must be a color, not ', friendly_typeof(c3), '.'), call = NULL)
  image_draw_triangle_gradient_(dst, v1, v2, v3, c1, c2, c3)
  invisible(dst)
}

#' Image Draw Triangle Lines
#'
#' Draw triangle outline within an image.
#'
#' @param dst An image.
#' @param v1 A numeric vector of length 2.
#' @param v2 A numeric vector of length 2.
#' @param v3 A numeric vector of length 2.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawTriangleLines(Image * dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_triangle_lines")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_triangle_lines(img, c(100, 10), c(10, 190), c(190, 190), "blue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_triangle_lines <- function(dst, v1, v2, v3, color) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    v1 <- .vec_recycle(v1, n, 2)
    v2 <- .vec_recycle(v2, n, 2)
    v3 <- .vec_recycle(v3, n, 2)
    color <- .color_recycle(color, n)
    image_draw_triangle_lines_vectorized_(dst, v1, v2, v3, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(v1)) abort(paste0('`v1` must be a numeric vector of length 2, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_2(v2)) abort(paste0('`v2` must be a numeric vector of length 2, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_2(v3)) abort(paste0('`v3` must be a numeric vector of length 2, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_triangle_lines_(dst, v1, v2, v3, color)
  invisible(dst)
}

#' Image Draw Rectangle
#'
#' Draw rectangle within an image.
#'
#' @param dst An image.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param width An integer.
#' @param height An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectangle(Image * dst, int posX, int posY, int width, int height, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_rectangle(img, 50L, 50L, 100L, 80L, "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle <- function(dst, pos_x, pos_y, width, height, color) {
  lens <- c(length(pos_x), length(pos_y), length(width), length(height), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_rectangle_vectorized_(dst, pos_x, pos_y, width, height, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_rectangle_(dst, pos_x, pos_y, width, height, color)
  invisible(dst)
}

#' Image Draw Rectangle V
#'
#' Draw rectangle within an image (Vector version).
#'
#' @param dst An image.
#' @param position A numeric vector of length 2.
#' @param size A numeric vector of length 2.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectangleV(Image * dst, Vector2 position, Vector2 size, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle_v")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_rectangle_v(img, c(50, 50), c(100, 80), "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle_v <- function(dst, position, size, color) {
  lens <- c(.vec_len(position), .vec_len(size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    position <- .vec_recycle(position, n, 2)
    size <- .vec_recycle(size, n, 2)
    color <- .color_recycle(color, n)
    image_draw_rectangle_v_vectorized_(dst, position, size, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_2(size)) abort(paste0('`size` must be a numeric vector of length 2, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_rectangle_v_(dst, position, size, color)
  invisible(dst)
}

#' Image Draw Rectangle Rec
#'
#' Draw rectangle within an image.
#'
#' @param dst An image.
#' @param rec A rectangle.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectangleRec(Image * dst, Rectangle rec, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle_rec")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_rectangle_rec(img, rectangle(50, 50, 100, 80), "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle_rec <- function(dst, rec, color) {
  lens <- c(.struct_len(rec), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    rec <- .struct_recycle(rec, n)
    color <- .color_recycle(color, n)
    image_draw_rectangle_rec_vectorized_(dst, rec, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_rectangle_rec_(dst, rec, color)
  invisible(dst)
}

#' Image Draw Rectangle Pro
#'
#' Draw a color-filled rectangle with pro parameters within and image.
#'
#' @param dst An image.
#' @param rec A rectangle.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectanglePro(Image * dst, Rectangle rec, Vector2 origin, float rotation, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle_pro")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_rectangle_pro(img, rectangle(50, 60, 100, 80), c(50, 40), 30, "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle_pro <- function(dst, rec, origin, rotation, color) {
  lens <- c(.struct_len(rec), .vec_len(origin), length(rotation), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    rec <- .struct_recycle(rec, n)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_rectangle_pro_vectorized_(dst, rec, origin, rotation, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_rectangle_pro_(dst, rec, origin, rotation, color)
  invisible(dst)
}

#' Image Draw Rectangle Lines
#'
#' Draw rectangle lines within an image.
#'
#' @param dst An image.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param width An integer.
#' @param height An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectangleLines(Image * dst, int posX, int posY, int width, int height, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle_lines")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_rectangle_lines(img, 50L, 50L, 100L, 80L, "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle_lines <- function(dst, pos_x, pos_y, width, height, color) {
  lens <- c(length(pos_x), length(pos_y), length(width), length(height), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_rectangle_lines_vectorized_(dst, pos_x, pos_y, width, height, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_rectangle_lines_(dst, pos_x, pos_y, width, height, color)
  invisible(dst)
}

#' Image Draw Rectangle Lines Ex
#'
#' Draw rectangle lines within an image with line thickness.
#'
#' @param dst An image.
#' @param rec A rectangle.
#' @param thick An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectangleLinesEx(Image * dst, Rectangle rec, int thick, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle_lines_ex")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_rectangle_lines_ex(img, rectangle(50, 50, 100, 80), 5L, "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle_lines_ex <- function(dst, rec, thick, color) {
  lens <- c(.struct_len(rec), length(thick), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    rec <- .struct_recycle(rec, n)
    thick <- rep(thick, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_rectangle_lines_ex_vectorized_(dst, rec, thick, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_int(thick)) abort(paste0('`thick` must be an integer, not ', friendly_typeof(thick), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_rectangle_lines_ex_(dst, rec, thick, color)
  invisible(dst)
}

#' Image Draw Rectangle Gradient Ex
#'
#' Draw rectangle with gradient colors within an image, counter-clockwise color order.
#'
#' @param dst An image.
#' @param rec A rectangle.
#' @param col1 A color.
#' @param col2 A color.
#' @param col3 A color.
#' @param col4 A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawRectangleGradientEx(Image * dst, Rectangle rec, Color col1, Color col2, Color col3, Color col4);
#' ```
#'
#' @eval .family_seealso("image_draw_rectangle_gradient_ex")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' rec <- rectangle(50, 50, 100, 80)
#' image_draw_rectangle_gradient_ex(img, rec, "tomato", "gold", "steelblue", "white")
#' img
#' unload_image(img)
#'
#' @export
image_draw_rectangle_gradient_ex <- function(dst, rec, col1, col2, col3, col4) {
  lens <- c(.struct_len(rec), .color_len(col1), .color_len(col2), .color_len(col3), .color_len(col4))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    rec <- .struct_recycle(rec, n)
    col1 <- .color_recycle(col1, n)
    col2 <- .color_recycle(col2, n)
    col3 <- .color_recycle(col3, n)
    col4 <- .color_recycle(col4, n)
    image_draw_rectangle_gradient_ex_vectorized_(dst, rec, col1, col2, col3, col4)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_rectangle(rec)) abort(paste0('`rec` must be a rectangle, not ', friendly_typeof(rec), '.'), call = NULL)
  if (!is_color(col1)) abort(paste0('`col1` must be a color, not ', friendly_typeof(col1), '.'), call = NULL)
  if (!is_color(col2)) abort(paste0('`col2` must be a color, not ', friendly_typeof(col2), '.'), call = NULL)
  if (!is_color(col3)) abort(paste0('`col3` must be a color, not ', friendly_typeof(col3), '.'), call = NULL)
  if (!is_color(col4)) abort(paste0('`col4` must be a color, not ', friendly_typeof(col4), '.'), call = NULL)
  image_draw_rectangle_gradient_ex_(dst, rec, col1, col2, col3, col4)
  invisible(dst)
}

#' Image Draw Circle
#'
#' Draw a filled circle within an image.
#'
#' @param dst An image.
#' @param center_x An integer.
#' @param center_y An integer.
#' @param radius An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawCircle(Image * dst, int centerX, int centerY, int radius, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_circle")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_circle(img, c(50L, 100L, 150L), 100L, 20L, c("tomato", "gold", "steelblue"))
#' img
#' unload_image(img)
#'
#' @export
image_draw_circle <- function(dst, center_x, center_y, radius, color) {
  lens <- c(length(center_x), length(center_y), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    center_x <- rep(center_x, length.out = n)
    center_y <- rep(center_y, length.out = n)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_circle_vectorized_(dst, center_x, center_y, radius, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_int(center_x)) abort(paste0('`center_x` must be an integer, not ', friendly_typeof(center_x), '.'), call = NULL)
  if (!is_int(center_y)) abort(paste0('`center_y` must be an integer, not ', friendly_typeof(center_y), '.'), call = NULL)
  if (!is_int(radius)) abort(paste0('`radius` must be an integer, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_circle_(dst, center_x, center_y, radius, color)
  invisible(dst)
}

#' Image Draw Circle V
#'
#' Draw a filled circle within an image (Vector version).
#'
#' @param dst An image.
#' @param center A numeric vector of length 2.
#' @param radius An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawCircleV(Image * dst, Vector2 center, int radius, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_circle_v")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_circle_v(img, c(100, 100), 60L, "steelblue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_circle_v <- function(dst, center, radius, color) {
  lens <- c(.vec_len(center), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_circle_v_vectorized_(dst, center, radius, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_int(radius)) abort(paste0('`radius` must be an integer, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_circle_v_(dst, center, radius, color)
  invisible(dst)
}

#' Image Draw Circle Lines
#'
#' Draw circle outline within an image.
#'
#' @param dst An image.
#' @param center_x An integer.
#' @param center_y An integer.
#' @param radius An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawCircleLines(Image * dst, int centerX, int centerY, int radius, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_circle_lines")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_circle_lines(img, 100L, 100L, 60L, "steelblue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_circle_lines <- function(dst, center_x, center_y, radius, color) {
  lens <- c(length(center_x), length(center_y), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    center_x <- rep(center_x, length.out = n)
    center_y <- rep(center_y, length.out = n)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_circle_lines_vectorized_(dst, center_x, center_y, radius, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_int(center_x)) abort(paste0('`center_x` must be an integer, not ', friendly_typeof(center_x), '.'), call = NULL)
  if (!is_int(center_y)) abort(paste0('`center_y` must be an integer, not ', friendly_typeof(center_y), '.'), call = NULL)
  if (!is_int(radius)) abort(paste0('`radius` must be an integer, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_circle_lines_(dst, center_x, center_y, radius, color)
  invisible(dst)
}

#' Image Draw Circle Lines V
#'
#' Draw circle outline within an image (Vector version).
#'
#' @param dst An image.
#' @param center A numeric vector of length 2.
#' @param radius An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawCircleLinesV(Image * dst, Vector2 center, int radius, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_circle_lines_v")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_circle_lines_v(img, c(100, 100), 60L, "steelblue")
#' img
#' unload_image(img)
#'
#' @export
image_draw_circle_lines_v <- function(dst, center, radius, color) {
  lens <- c(.vec_len(center), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_circle_lines_v_vectorized_(dst, center, radius, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_int(radius)) abort(paste0('`radius` must be an integer, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_circle_lines_v_(dst, center, radius, color)
  invisible(dst)
}

#' Image Draw Circle Gradient
#'
#' Draw a gradient-filled circle within an image.
#'
#' @param dst An image.
#' @param center A numeric vector of length 2.
#' @param radius A number.
#' @param inner A color.
#' @param outer A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawCircleGradient(Image * dst, Vector2 center, float radius, Color inner, Color outer);
#' ```
#'
#' @eval .family_seealso("image_draw_circle_gradient")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' image_draw_circle_gradient(img, c(100, 100), 80, "gold", "tomato")
#' img
#' unload_image(img)
#'
#' @export
image_draw_circle_gradient <- function(dst, center, radius, inner, outer) {
  lens <- c(.vec_len(center), length(radius), .color_len(inner), .color_len(outer))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    center <- .vec_recycle(center, n, 2)
    radius <- rep(radius, length.out = n)
    inner <- .color_recycle(inner, n)
    outer <- .color_recycle(outer, n)
    image_draw_circle_gradient_vectorized_(dst, center, radius, inner, outer)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_vector_2(center)) abort(paste0('`center` must be a numeric vector of length 2, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(inner)) abort(paste0('`inner` must be a color, not ', friendly_typeof(inner), '.'), call = NULL)
  if (!is_color(outer)) abort(paste0('`outer` must be a color, not ', friendly_typeof(outer), '.'), call = NULL)
  image_draw_circle_gradient_(dst, center, radius, inner, outer)
  invisible(dst)
}

#' Image Draw Image
#'
#' Draw an image within an image.
#'
#' @param dst An image.
#' @param src An image.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param tint A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawImage(Image * dst, Image src, int posX, int posY, Color tint);
#' ```
#'
#' @eval .family_seealso("image_draw_image")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
#' image_draw_image(img, src, 20L, 20L, "white")
#' unload_image(src)
#' img
#' unload_image(img)
#'
#' @export
image_draw_image <- function(dst, src, pos_x, pos_y, tint) {
  lens <- c(.struct_len(src), length(pos_x), length(pos_y), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    src <- .struct_recycle(src, n)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    tint <- .color_recycle(tint, n)
    image_draw_image_vectorized_(dst, src, pos_x, pos_y, tint)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_image(src)) abort(paste0('`src` must be an image, not ', friendly_typeof(src), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  image_draw_image_(dst, src, pos_x, pos_y, tint)
  invisible(dst)
}

#' Image Draw Image Ex
#'
#' Draw an image with scaling and rotation within an image.
#'
#' @param dst An image.
#' @param src An image.
#' @param position A numeric vector of length 2.
#' @param rotation A number.
#' @param scale A number.
#' @param tint A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawImageEx(Image * dst, Image src, Vector2 position, float rotation, float scale, Color tint);
#' ```
#'
#' @eval .family_seealso("image_draw_image_ex")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
#' image_draw_image_ex(img, src, c(100, 20), 45, 1.5, "white")
#' unload_image(src)
#' img
#' unload_image(img)
#'
#' @export
image_draw_image_ex <- function(dst, src, position, rotation, scale, tint) {
  lens <- c(.struct_len(src), .vec_len(position), length(rotation), length(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    src <- .struct_recycle(src, n)
    position <- .vec_recycle(position, n, 2)
    rotation <- rep(rotation, length.out = n)
    scale <- rep(scale, length.out = n)
    tint <- .color_recycle(tint, n)
    image_draw_image_ex_vectorized_(dst, src, position, rotation, scale, tint)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_image(src)) abort(paste0('`src` must be an image, not ', friendly_typeof(src), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_float(scale)) abort(paste0('`scale` must be a number, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  image_draw_image_ex_(dst, src, position, rotation, scale, tint)
  invisible(dst)
}

#' Image Draw Image Rec
#'
#' Draw a part of an image defined by a rectangle within an image.
#'
#' @param dst An image.
#' @param src An image.
#' @param src_rec A rectangle.
#' @param position A numeric vector of length 2.
#' @param tint A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawImageRec(Image * dst, Image src, Rectangle srcRec, Vector2 position, Color tint);
#' ```
#'
#' @eval .family_seealso("image_draw_image_rec")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
#' image_draw_image_rec(img, src, rectangle(0, 0, 30, 60), c(20, 20), "white")
#' unload_image(src)
#' img
#' unload_image(img)
#'
#' @export
image_draw_image_rec <- function(dst, src, src_rec, position, tint) {
  lens <- c(.struct_len(src), .struct_len(src_rec), .vec_len(position), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    src <- .struct_recycle(src, n)
    src_rec <- .struct_recycle(src_rec, n)
    position <- .vec_recycle(position, n, 2)
    tint <- .color_recycle(tint, n)
    image_draw_image_rec_vectorized_(dst, src, src_rec, position, tint)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_image(src)) abort(paste0('`src` must be an image, not ', friendly_typeof(src), '.'), call = NULL)
  if (!is_rectangle(src_rec)) abort(paste0('`src_rec` must be a rectangle, not ', friendly_typeof(src_rec), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  image_draw_image_rec_(dst, src, src_rec, position, tint)
  invisible(dst)
}

#' Image Draw Image Pro
#'
#' Draw a part of an image defined by a rectangle into destination rectangle, with scaling and rotation, within an image.
#'
#' @param dst An image.
#' @param src An image.
#' @param src_rec A rectangle.
#' @param dst_rec A rectangle.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param tint A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @details Raylib 6.2 ignores `origin` and `rotation`. Use [image_draw_image_ex()] to draw a rotated image.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawImagePro(Image * dst, Image src, Rectangle srcRec, Rectangle dstRec, Vector2 origin, float rotation, Color tint);
#' ```
#'
#' @eval .family_seealso("image_draw_image_pro")
#'
#' @examples
#' img <- gen_image_color(200L, 200L, "white")
#' src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
#' from <- rectangle(0, 0, 30, 30)
#' to <- rectangle(20, 20, 160, 160)
#' image_draw_image_pro(img, src, from, to, c(0, 0), 0, "white")
#' unload_image(src)
#' img
#' unload_image(img)
#'
#' @export
image_draw_image_pro <- function(dst, src, src_rec, dst_rec, origin, rotation, tint) {
  lens <- c(.struct_len(src), .struct_len(src_rec), .struct_len(dst_rec), .vec_len(origin), length(rotation), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    src <- .struct_recycle(src, n)
    src_rec <- .struct_recycle(src_rec, n)
    dst_rec <- .struct_recycle(dst_rec, n)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    tint <- .color_recycle(tint, n)
    image_draw_image_pro_vectorized_(dst, src, src_rec, dst_rec, origin, rotation, tint)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_image(src)) abort(paste0('`src` must be an image, not ', friendly_typeof(src), '.'), call = NULL)
  if (!is_rectangle(src_rec)) abort(paste0('`src_rec` must be a rectangle, not ', friendly_typeof(src_rec), '.'), call = NULL)
  if (!is_rectangle(dst_rec)) abort(paste0('`dst_rec` must be a rectangle, not ', friendly_typeof(dst_rec), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  image_draw_image_pro_(dst, src, src_rec, dst_rec, origin, rotation, tint)
  invisible(dst)
}

#' Image Draw Text
#'
#' Draw text (using default font) within an image (destination).
#'
#' @param dst An image.
#' @param text A string.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param font_size An integer.
#' @param color A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawText(Image * dst, const char * text, int posX, int posY, int fontSize, Color color);
#' ```
#'
#' @eval .family_seealso("image_draw_text")
#'
#' @examplesIf has_display()
#' img <- gen_image_color(200L, 200L, "white")
#' with_window({
#'   image_draw_text(img, "Hello", 20L, 80L, 40L, "tomato")
#' })
#' img
#' unload_image(img)
#'
#' @export
image_draw_text <- function(dst, text, pos_x, pos_y, font_size, color) {
  lens <- c(length(text), length(pos_x), length(pos_y), length(font_size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    text <- rep(text, length.out = n)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    font_size <- rep(font_size, length.out = n)
    color <- .color_recycle(color, n)
    image_draw_text_vectorized_(dst, text, pos_x, pos_y, font_size, color)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(font_size)) abort(paste0('`font_size` must be an integer, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  image_draw_text_(dst, text, pos_x, pos_y, font_size, color)
  invisible(dst)
}

#' Image Draw Text Ex
#'
#' Draw text (custom sprite font) within an image (destination).
#'
#' @param dst An image.
#' @param font A font.
#' @param text A string.
#' @param position A numeric vector of length 2.
#' @param font_size A number.
#' @param spacing A number.
#' @param tint A color.
#'
#' @return `dst`, invisibly. The image is changed in place, so the result doesn't need to be assigned. Use [image_copy()] first to keep the original.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ImageDrawTextEx(Image * dst, Font font, const char * text, Vector2 position, float fontSize, float spacing, Color tint);
#' ```
#'
#' @eval .family_seealso("image_draw_text_ex")
#'
#' @examplesIf has_display()
#' img <- gen_image_color(200L, 200L, "white")
#' with_window({
#'   image_draw_text_ex(img, get_font_default(), "Hello", c(20, 80), 40, 4, "tomato")
#' })
#' img
#' unload_image(img)
#'
#' @export
image_draw_text_ex <- function(dst, font, text, position, font_size, spacing, tint) {
  lens <- c(.struct_len(font), length(text), .vec_len(position), length(font_size), length(spacing), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
    font <- .struct_recycle(font, n)
    text <- rep(text, length.out = n)
    position <- .vec_recycle(position, n, 2)
    font_size <- rep(font_size, length.out = n)
    spacing <- rep(spacing, length.out = n)
    tint <- .color_recycle(tint, n)
    image_draw_text_ex_vectorized_(dst, font, text, position, font_size, spacing, tint)
    return(invisible(dst))
  }
  if (!is_image(dst)) abort(paste0('`dst` must be an image, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(font_size)) abort(paste0('`font_size` must be a number, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  image_draw_text_ex_(dst, font, text, position, font_size, spacing, tint)
  invisible(dst)
}

#' Load Texture
#'
#' Load texture from file into GPU memory (VRAM).
#'
#' @param file_name A string.
#'
#' @return An object of class `texture` with fields `id`, `width`, `height`, `mipmaps`, and `format`: the image from `file_name` loaded into GPU memory, or a texture with `id` 0 if the file could not be loaded. Free it with [unload_texture()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Texture2D LoadTexture(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_texture")
#'
#' @examplesIf has_display()
#' img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
#' png_file <- tempfile(fileext = ".png")
#' export_image(img, png_file)
#' unload_image(img)
#' with_window({
#'   tex <- load_texture(png_file)
#'   out <- raylibr_screenshot(function() draw_texture(tex, 50L, 50L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#' unlink(png_file)
#'
#' @export
load_texture <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_texture_(file_name)
}

#' Load Texture From Image
#'
#' Load texture from image data.
#'
#' @param image An image.
#'
#' @return An object of class `texture` with fields `id`, `width`, `height`, `mipmaps`, and `format`: the pixel data of `image` uploaded to GPU memory. Free it with [unload_texture()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Texture2D LoadTextureFromImage(Image image);
#' ```
#'
#' @eval .family_seealso("load_texture_from_image")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "steelblue", "white")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture(tex, 50L, 50L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
load_texture_from_image <- function(image) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  load_texture_from_image_(image)
}

#' Load Render Texture
#'
#' Load texture for rendering (framebuffer).
#'
#' @param width An integer.
#' @param height An integer.
#'
#' @return An object of class `render_texture` with fields `id`, `texture`, and `depth`: an off-screen render target of `width` x `height` pixels. Free it with [unload_render_texture()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RenderTexture2D LoadRenderTexture(int width, int height);
#' ```
#'
#' @eval .family_seealso("load_render_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   rt <- load_render_texture(320L, 240L)
#'   id <- rt$id
#'   unload_render_texture(rt)
#'   id
#' })
#'
#' @export
load_render_texture <- function(width, height) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  load_render_texture_(width, height)
}

#' Load Render Texture Ex
#'
#' Load texture for rendering (framebuffer), with specific format.
#'
#' @param width An integer.
#' @param height An integer.
#' @param format An integer.
#'
#' @return An object of class `render_texture` with fields `id`, `texture`, and `depth`: an off-screen render target of `width` x `height` pixels in the given pixel `format`. Compressed formats are not supported and give a render texture with `id` 0. Free it with [unload_render_texture()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RenderTexture2D LoadRenderTextureEx(int width, int height, int format);
#' ```
#'
#' @eval .family_seealso("load_render_texture_ex")
#'
#' @examplesIf has_display()
#' with_window({
#'   rt <- load_render_texture_ex(320L, 240L, 7L)  # format 7 = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
#'   format <- rt$texture$format
#'   unload_render_texture(rt)
#'   format
#' })
#'
#' @export
load_render_texture_ex <- function(width, height, format) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(format)) abort(paste0('`format` must be an integer, not ', friendly_typeof(format), '.'), call = NULL)
  load_render_texture_ex_(width, height, format)
}

#' Is Texture Valid
#'
#' Check if texture is valid (loaded in GPU).
#'
#' @param texture A texture.
#'
#' @return `TRUE` if `texture` is loaded on the GPU, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsTextureValid(Texture2D texture);
#' ```
#'
#' @eval .family_seealso("is_texture_valid")
#'
#' @examples
#' is_texture_valid(texture(0L, 64L, 64L, 1L, 7L))
#'
#' @export
is_texture_valid <- function(texture) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  is_texture_valid_(texture)
}

#' Unload Texture
#'
#' Unload texture from GPU memory (VRAM).
#'
#' @param texture A texture.
#'
#' @return No return value, called for the side effect of freeing the memory used by `texture`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadTexture(Texture2D texture);
#' ```
#'
#' @eval .family_seealso("unload_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(32L, 32L, "navy")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   unload_texture(tex)
#' })
#'
#' @export
unload_texture <- function(texture) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  unload_texture_(texture)
}

#' Is Render Texture Valid
#'
#' Check if render texture is valid (loaded in GPU).
#'
#' @param target A render texture.
#'
#' @return `TRUE` if `target` is a valid render texture loaded on the GPU, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsRenderTextureValid(RenderTexture2D target);
#' ```
#'
#' @eval .family_seealso("is_render_texture_valid")
#'
#' @examplesIf has_display()
#' with_window({
#'   rt <- load_render_texture(100L, 100L)
#'   valid <- is_render_texture_valid(rt)
#'   unload_render_texture(rt)
#'   valid
#' })
#'
#' @export
is_render_texture_valid <- function(target) {
  if (!is_render_texture(target)) abort(paste0('`target` must be a render texture, not ', friendly_typeof(target), '.'), call = NULL)
  is_render_texture_valid_(target)
}

#' Unload Render Texture
#'
#' Unload render texture from GPU memory (VRAM).
#'
#' @param target A render texture.
#'
#' @return No return value, called for the side effect of freeing the memory used by `target`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadRenderTexture(RenderTexture2D target);
#' ```
#'
#' @eval .family_seealso("unload_render_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   rt <- load_render_texture(100L, 100L)
#'   unload_render_texture(rt)
#' })
#'
#' @export
unload_render_texture <- function(target) {
  if (!is_render_texture(target)) abort(paste0('`target` must be a render texture, not ', friendly_typeof(target), '.'), call = NULL)
  unload_render_texture_(target)
}

#' Set Texture Filter
#'
#' Set texture scaling filter mode.
#'
#' @param texture A texture.
#' @param filter An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetTextureFilter(Texture2D texture, int filter);
#' ```
#'
#' @eval .family_seealso("set_texture_filter")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "gray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   set_texture_filter(tex, 1L)  # 1 = TEXTURE_FILTER_BILINEAR
#'   out <- raylibr_screenshot(function() draw_texture_ex(tex, c(50, 50), 0.0, 2.0, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
set_texture_filter <- function(texture, filter) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_int(filter)) abort(paste0('`filter` must be an integer, not ', friendly_typeof(filter), '.'), call = NULL)
  set_texture_filter_(texture, filter)
}

#' Set Texture Wrap
#'
#' Set texture wrapping mode.
#'
#' @param texture A texture.
#' @param wrap An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetTextureWrap(Texture2D texture, int wrap);
#' ```
#'
#' @eval .family_seealso("set_texture_wrap")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(32L, 32L, 8L, 8L, "white", "lightgray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   set_texture_wrap(tex, 0L)  # 0 = TEXTURE_WRAP_REPEAT
#'   out <- raylibr_screenshot(function() draw_texture_ex(tex, c(50, 50), 0.0, 3.0, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
set_texture_wrap <- function(texture, wrap) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_int(wrap)) abort(paste0('`wrap` must be an integer, not ', friendly_typeof(wrap), '.'), call = NULL)
  set_texture_wrap_(texture, wrap)
}

#' Draw Texture
#'
#' Draw a Texture2D.
#'
#' @param texture A texture.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTexture(Texture2D texture, int posX, int posY, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_texture")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture(tex, 50L, 50L, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
draw_texture <- function(texture, pos_x, pos_y, tint) {
  lens <- c(.struct_len(texture), length(pos_x), length(pos_y), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    texture <- .struct_recycle(texture, n)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_texture_vectorized_(texture, pos_x, pos_y, tint))
  }
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_texture_(texture, pos_x, pos_y, tint)
}

#' Draw Texture V
#'
#' Draw a Texture2D with position defined as Vector2.
#'
#' @param texture A texture.
#' @param position A numeric vector of length 2.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextureV(Texture2D texture, Vector2 position, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_texture_v")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_color(64L, 64L, "gold")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture_v(tex, c(50, 50), "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
draw_texture_v <- function(texture, position, tint) {
  lens <- c(.struct_len(texture), .vec_len(position), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    texture <- .struct_recycle(texture, n)
    position <- .vec_recycle(position, n, 2)
    tint <- .color_recycle(tint, n)
    return(draw_texture_v_vectorized_(texture, position, tint))
  }
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_texture_v_(texture, position, tint)
}

#' Draw Texture Ex
#'
#' Draw a Texture2D with rotation and scale.
#'
#' @param texture A texture.
#' @param position A numeric vector of length 2.
#' @param rotation A number.
#' @param scale A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextureEx(Texture2D texture, Vector2 position, float rotation, float scale, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_texture_ex")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "coral", "white")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   out <- raylibr_screenshot(function() draw_texture_ex(tex, c(100, 50), 30.0, 1.5, "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
draw_texture_ex <- function(texture, position, rotation, scale, tint) {
  lens <- c(.struct_len(texture), .vec_len(position), length(rotation), length(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    texture <- .struct_recycle(texture, n)
    position <- .vec_recycle(position, n, 2)
    rotation <- rep(rotation, length.out = n)
    scale <- rep(scale, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_texture_ex_vectorized_(texture, position, rotation, scale, tint))
  }
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_float(scale)) abort(paste0('`scale` must be a number, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_texture_ex_(texture, position, rotation, scale, tint)
}

#' Draw Texture Rec
#'
#' Draw a part of a texture defined by a rectangle.
#'
#' @param texture A texture.
#' @param source A rectangle.
#' @param position A numeric vector of length 2.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextureRec(Texture2D texture, Rectangle rec, Vector2 position, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_texture_rec")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   src <- rectangle(0, 0, 32, 32)
#'   out <- raylibr_screenshot(function() draw_texture_rec(tex, src, c(50, 50), "white"))
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
draw_texture_rec <- function(texture, source, position, tint) {
  lens <- c(.struct_len(texture), .struct_len(source), .vec_len(position), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    texture <- .struct_recycle(texture, n)
    source <- .struct_recycle(source, n)
    position <- .vec_recycle(position, n, 2)
    tint <- .color_recycle(tint, n)
    return(draw_texture_rec_vectorized_(texture, source, position, tint))
  }
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_rectangle(source)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(source), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_texture_rec_(texture, source, position, tint)
}

#' Draw Texture Pro
#'
#' Draw a part of a texture defined by a source rectangle to destination rectangle, with scaling and rotation.
#'
#' @param texture A texture.
#' @param source A rectangle.
#' @param dest A rectangle.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTexturePro(Texture2D texture, Rectangle srcrec, Rectangle dstrec, Vector2 origin, float rotation, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_texture_pro")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   src <- rectangle(0, 0, 64, 64)
#'   dst <- rectangle(100, 100, 128, 128)
#'   out <- raylibr_screenshot(function() {
#'     draw_texture_pro(tex, src, dst, c(0, 0), 15.0, "white")
#'   })
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
draw_texture_pro <- function(texture, source, dest, origin, rotation, tint) {
  lens <- c(.struct_len(texture), .struct_len(source), .struct_len(dest), .vec_len(origin), length(rotation), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    texture <- .struct_recycle(texture, n)
    source <- .struct_recycle(source, n)
    dest <- .struct_recycle(dest, n)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_texture_pro_vectorized_(texture, source, dest, origin, rotation, tint))
  }
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_rectangle(source)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(source), '.'), call = NULL)
  if (!is_rectangle(dest)) abort(paste0('`dest` must be a rectangle, not ', friendly_typeof(dest), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_texture_pro_(texture, source, dest, origin, rotation, tint)
}

#' Draw Texture N Patch
#'
#' Draw a texture (or part of it) that stretches or shrinks nicely.
#'
#' @param texture A texture.
#' @param n_patch_info An n_patch_info.
#' @param dest A rectangle.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextureNPatch(Texture2D texture, NPatchInfo nPatchInfo, Rectangle dstrec, Vector2 origin, float rotation, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_texture_n_patch")
#'
#' @examplesIf has_display()
#' with_window({
#'   img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
#'   tex <- load_texture_from_image(img)
#'   unload_image(img)
#'   npi <- n_patch_info(rectangle(0, 0, 64, 64), 8L, 8L, 8L, 8L, 0L)  # 0 = 9-patch
#'   dst <- rectangle(50, 50, 200, 150)
#'   out <- raylibr_screenshot(function() {
#'     draw_texture_n_patch(tex, npi, dst, c(0, 0), 0.0, "white")
#'   })
#'   unload_texture(tex)
#'   out
#' })
#'
#' @export
draw_texture_n_patch <- function(texture, n_patch_info, dest, origin, rotation, tint) {
  lens <- c(.struct_len(texture), .struct_len(n_patch_info), .struct_len(dest), .vec_len(origin), length(rotation), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    texture <- .struct_recycle(texture, n)
    n_patch_info <- .struct_recycle(n_patch_info, n)
    dest <- .struct_recycle(dest, n)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_texture_n_patch_vectorized_(texture, n_patch_info, dest, origin, rotation, tint))
  }
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_n_patch_info(n_patch_info)) abort(paste0('`n_patch_info` must be an n_patch_info, not ', friendly_typeof(n_patch_info), '.'), call = NULL)
  if (!is_rectangle(dest)) abort(paste0('`dest` must be a rectangle, not ', friendly_typeof(dest), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_texture_n_patch_(texture, n_patch_info, dest, origin, rotation, tint)
}

#' Color Is Equal
#'
#' Check if two colors are equal.
#'
#' @param col1 A color.
#' @param col2 A color.
#'
#' @return `TRUE` if `col1` and `col2` have identical RGBA components, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ColorIsEqual(Color col1, Color col2);
#' ```
#'
#' @eval .family_seealso("color_is_equal")
#'
#' @examples
#' color_is_equal("red", "red")
#'
#' @export
color_is_equal <- function(col1, col2) {
  if (!is_color(col1)) abort(paste0('`col1` must be a color, not ', friendly_typeof(col1), '.'), call = NULL)
  if (!is_color(col2)) abort(paste0('`col2` must be a color, not ', friendly_typeof(col2), '.'), call = NULL)
  color_is_equal_(col1, col2)
}

#' Fade
#'
#' Get color with alpha applied, alpha goes from 0.0f to 1.0f.
#'
#' @param color A color.
#' @param alpha A number.
#'
#' @return A color (an object of class `color`): `color` with its alpha component set to `alpha` (0.0 = fully transparent, 1.0 = fully opaque).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color Fade(Color color, float alpha);
#' ```
#'
#' @eval .family_seealso("fade")
#'
#' @examples
#' fade("red", 0.0)
#'
#' @export
fade <- function(color, alpha) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_float(alpha)) abort(paste0('`alpha` must be a number, not ', friendly_typeof(alpha), '.'), call = NULL)
  fade_(color, alpha)
}

#' Color To Int
#'
#' Get hexadecimal value for a Color (0xRRGGBBAA).
#'
#' @param color A color.
#'
#' @return A single integer: the packed 32-bit hexadecimal representation of `color` as 0xRRGGBBAA.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int ColorToInt(Color color);
#' ```
#'
#' @eval .family_seealso("color_to_int")
#'
#' @examples
#' color_to_int("red")
#'
#' @export
color_to_int <- function(color) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  color_to_int_(color)
}

#' Color Normalize
#'
#' Get Color normalized as float \\[0..1\\].
#'
#' @param color A color.
#'
#' @return A numeric vector of length 4 (x, y, z, w): the RGBA components of `color` normalized to \[0, 1\], in the order red, green, blue, alpha.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector4 ColorNormalize(Color color);
#' ```
#'
#' @eval .family_seealso("color_normalize")
#'
#' @examples
#' color_normalize("red")
#'
#' @export
color_normalize <- function(color) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  color_normalize_(color)
}

#' Color From Normalized
#'
#' Get Color from normalized values \\[0..1\\].
#'
#' @param normalized A numeric vector of length 4.
#'
#' @return A color (an object of class `color`): the RGBA color corresponding to the normalized float components in `normalized` (each component in \[0, 1\]).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorFromNormalized(Vector4 normalized);
#' ```
#'
#' @eval .family_seealso("color_from_normalized")
#'
#' @examples
#' color_from_normalized(c(0, 0, 0, 1))
#'
#' @export
color_from_normalized <- function(normalized) {
  if (!is_vector_4(normalized)) abort(paste0('`normalized` must be a numeric vector of length 4, not ', friendly_typeof(normalized), '.'), call = NULL)
  color_from_normalized_(normalized)
}

#' Color To Hsv
#'
#' Get HSV values for a Color, hue \\[0..360\\], saturation/value \\[0..1\\].
#'
#' @param color A color.
#'
#' @return A numeric vector of length 3 (x, y, z): the hue (0 to 360 degrees), saturation (0 to 1), and value (0 to 1) of `color`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector3 ColorToHSV(Color color);
#' ```
#'
#' @eval .family_seealso("color_to_hsv")
#'
#' @examples
#' color_to_hsv("red")
#'
#' @export
color_to_hsv <- function(color) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  color_to_hsv_(color)
}

#' Color From Hsv
#'
#' Get a Color from HSV values, hue \\[0..360\\], saturation/value \\[0..1\\].
#'
#' @param hue A number.
#' @param saturation A number.
#' @param value A number.
#'
#' @return A color (an object of class `color`): the RGBA color for the given `hue` (0 to 360 degrees), `saturation` (0 to 1), and `value` (0 to 1).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorFromHSV(float hue, float saturation, float value);
#' ```
#'
#' @eval .family_seealso("color_from_hsv")
#'
#' @examples
#' color_from_hsv(0.0, 0.0, 0.0)
#'
#' @export
color_from_hsv <- function(hue, saturation, value) {
  if (!is_float(hue)) abort(paste0('`hue` must be a number, not ', friendly_typeof(hue), '.'), call = NULL)
  if (!is_float(saturation)) abort(paste0('`saturation` must be a number, not ', friendly_typeof(saturation), '.'), call = NULL)
  if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
  color_from_hsv_(hue, saturation, value)
}

#' Color Tint
#'
#' Get color multiplied with another color.
#'
#' @param color A color.
#' @param tint A color.
#'
#' @return A color (an object of class `color`): `color` multiplied component-wise by `tint`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorTint(Color color, Color tint);
#' ```
#'
#' @eval .family_seealso("color_tint")
#'
#' @examples
#' color_tint("red", "red")
#'
#' @export
color_tint <- function(color, tint) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  color_tint_(color, tint)
}

#' Color Brightness
#'
#' Get color with brightness correction, brightness factor goes from -1.0f to 1.0f.
#'
#' @param color A color.
#' @param factor A number.
#'
#' @return A color (an object of class `color`): `color` with brightness adjusted by `factor` (-1.0 = fully dark, 1.0 = fully bright).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorBrightness(Color color, float factor);
#' ```
#'
#' @eval .family_seealso("color_brightness")
#'
#' @examples
#' color_brightness("red", 0.0)
#'
#' @export
color_brightness <- function(color, factor) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_float(factor)) abort(paste0('`factor` must be a number, not ', friendly_typeof(factor), '.'), call = NULL)
  color_brightness_(color, factor)
}

#' Color Contrast
#'
#' Get color with contrast correction, contrast values between -1.0f and 1.0f.
#'
#' @param color A color.
#' @param contrast A number.
#'
#' @return A color (an object of class `color`): `color` with contrast adjusted by `contrast` (range -1.0 to 1.0).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorContrast(Color color, float contrast);
#' ```
#'
#' @eval .family_seealso("color_contrast")
#'
#' @examples
#' color_contrast("red", 0.0)
#'
#' @export
color_contrast <- function(color, contrast) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_float(contrast)) abort(paste0('`contrast` must be a number, not ', friendly_typeof(contrast), '.'), call = NULL)
  color_contrast_(color, contrast)
}

#' Color Alpha
#'
#' Get color with alpha applied, alpha goes from 0.0f to 1.0f.
#'
#' @param color A color.
#' @param alpha A number.
#'
#' @return A color (an object of class `color`): `color` with its alpha component set to `alpha` (0.0 = fully transparent, 1.0 = fully opaque).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorAlpha(Color color, float alpha);
#' ```
#'
#' @eval .family_seealso("color_alpha")
#'
#' @examples
#' color_alpha("red", 0.0)
#'
#' @export
color_alpha <- function(color, alpha) {
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_float(alpha)) abort(paste0('`alpha` must be a number, not ', friendly_typeof(alpha), '.'), call = NULL)
  color_alpha_(color, alpha)
}

#' Color Alpha Blend
#'
#' Get src alpha-blended into dst color with tint.
#'
#' @param dst A color.
#' @param src A color.
#' @param tint A color.
#'
#' @return A color (an object of class `color`): `src` alpha-blended into `dst`, tinted by `tint`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorAlphaBlend(Color dst, Color src, Color tint);
#' ```
#'
#' @eval .family_seealso("color_alpha_blend")
#'
#' @examples
#' color_alpha_blend("red", "red", "red")
#'
#' @export
color_alpha_blend <- function(dst, src, tint) {
  if (!is_color(dst)) abort(paste0('`dst` must be a color, not ', friendly_typeof(dst), '.'), call = NULL)
  if (!is_color(src)) abort(paste0('`src` must be a color, not ', friendly_typeof(src), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  color_alpha_blend_(dst, src, tint)
}

#' Color Lerp
#'
#' Get color lerp interpolation between two colors, factor \\[0.0f..1.0f\\].
#'
#' @param color1 A color.
#' @param color2 A color.
#' @param factor A number.
#'
#' @return A color (an object of class `color`): the linear interpolation between `color1` and `color2`, where `factor` = 0.0 gives `color1` and `factor` = 1.0 gives `color2`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color ColorLerp(Color color1, Color color2, float factor);
#' ```
#'
#' @eval .family_seealso("color_lerp")
#'
#' @examples
#' color_lerp("red", "red", 0.0)
#'
#' @export
color_lerp <- function(color1, color2, factor) {
  if (!is_color(color1)) abort(paste0('`color1` must be a color, not ', friendly_typeof(color1), '.'), call = NULL)
  if (!is_color(color2)) abort(paste0('`color2` must be a color, not ', friendly_typeof(color2), '.'), call = NULL)
  if (!is_float(factor)) abort(paste0('`factor` must be a number, not ', friendly_typeof(factor), '.'), call = NULL)
  color_lerp_(color1, color2, factor)
}

#' Get Color
#'
#' Get Color structure from hexadecimal value.
#'
#' @param hex_value A non-negative integer.
#'
#' @return A color (an object of class `color`): the RGBA color corresponding to the hexadecimal value `hex_value` (format 0xRRGGBBAA).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Color GetColor(unsigned int hexValue);
#' ```
#'
#' @eval .family_seealso("get_color")
#'
#' @examples
#' get_color(0L)
#'
#' @export
get_color <- function(hex_value) {
  if (!is_unsigned_int(hex_value)) abort(paste0('`hex_value` must be a non-negative integer, not ', friendly_typeof(hex_value), '.'), call = NULL)
  get_color_(hex_value)
}

#' Get Pixel Data Size
#'
#' Get pixel data size in bytes for certain format.
#'
#' @param width An integer.
#' @param height An integer.
#' @param format An integer.
#'
#' @return A single integer: the number of bytes required to store a `width` x `height` pixel image in `format`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetPixelDataSize(int width, int height, int format);
#' ```
#'
#' @eval .family_seealso("get_pixel_data_size")
#'
#' @examples
#' get_pixel_data_size(800L, 450L, 0L)
#'
#' @export
get_pixel_data_size <- function(width, height, format) {
  if (!is_int(width)) abort(paste0('`width` must be an integer, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_int(height)) abort(paste0('`height` must be an integer, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(format)) abort(paste0('`format` must be an integer, not ', friendly_typeof(format), '.'), call = NULL)
  get_pixel_data_size_(width, height, format)
}

#' Get Font Default
#'
#' Get the default Font.
#'
#'
#' @return An object of class `font`: the built-in default raylib font (8 x 8 pixel bitmap); no need to unload it.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Font GetFontDefault(void);
#' ```
#'
#' @eval .family_seealso("get_font_default")
#'
#' @examples
#' get_font_default()
#'
#' @export
get_font_default <- function() {
  get_font_default_()
}

#' Load Font
#'
#' Load font from file into GPU memory (VRAM).
#'
#' @param file_name A string.
#'
#' @return An object of class `font`: the font loaded from `file_name` into GPU memory, or the default font if the file could not be loaded. Free it with [unload_font()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Font LoadFont(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_font")
#'
#' @examplesIf has_display()
#' # load_font() also loads image files as sprite fonts: glyphs on a magenta
#' # background, with the same gap between glyphs as around them, starting
#' # with the space character
#' chars <- intToUtf8(32:126, multiple = TRUE)
#' with_window({
#'   sheet <- raylibr_screenshot(function() {
#'     clear_background("magenta")
#'     for (i in seq_along(chars)) {
#'       x <- 4L + ((i - 1L) %% 25L) * 22L
#'       y <- 4L + ((i - 1L) %/% 25L) * 28L
#'       draw_rectangle(x, y, 18L, 24L, "black")
#'       draw_text(chars[i], x + 3L, y + 2L, 20L, "yellow")
#'     }
#'   })
#'   font_file <- tempfile(fileext = ".png")
#'   export_image(sheet, font_file)
#'   font <- load_font(font_file)
#'   img <- raylibr_screenshot(function() {
#'     draw_text_ex(font, "Hello, sprite font!", c(20, 200), 28, 0, "white")
#'   })
#'   unload_font(font)
#'   unload_image(sheet)
#'   unlink(font_file)
#'   img
#' })
#'
#' @export
load_font <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_font_(file_name)
}

#' Load Font From Image
#'
#' Load font from Image (XNA style).
#'
#' @param image An image.
#' @param key A color.
#' @param first_char An integer.
#'
#' @return An object of class `font`: a bitmap font loaded from `image`, using `key` as the transparent color and `first_char` as the codepoint of the first glyph. Free it with [unload_font()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Font LoadFontFromImage(Image image, Color key, int firstChar);
#' ```
#'
#' @eval .family_seealso("load_font_from_image")
#'
#' @examplesIf has_display()
#' # A sprite font image: glyphs on a key colour (magenta), with the same gap
#' # between glyphs as around them. Here: the letters A to Z, so the first
#' # codepoint is 65 ("A")
#' with_window({
#'   sheet <- raylibr_screenshot(function() {
#'     clear_background("magenta")
#'     for (i in 1:26) {
#'       x <- 4L + (i - 1L) * 22L
#'       draw_rectangle(x, 4L, 18L, 24L, "black")
#'       draw_text(LETTERS[i], x + 3L, 6L, 20L, "yellow")
#'     }
#'   })
#'   font <- load_font_from_image(sheet, "magenta", 65L)
#'   img <- raylibr_screenshot(function() draw_text_ex(font, "HELLO", c(40, 40), 48, 4, "white"))
#'   unload_font(font)
#'   unload_image(sheet)
#'   img
#' })
#'
#' @export
load_font_from_image <- function(image, key, first_char) {
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  if (!is_color(key)) abort(paste0('`key` must be a color, not ', friendly_typeof(key), '.'), call = NULL)
  if (!is_int(first_char)) abort(paste0('`first_char` must be an integer, not ', friendly_typeof(first_char), '.'), call = NULL)
  load_font_from_image_(image, key, first_char)
}

#' Is Font Valid
#'
#' Check if font is valid (font data loaded, WARNING: GPU texture not checked).
#'
#' @param font A font.
#'
#' @return `TRUE` if `font` has glyph data loaded (note: the GPU texture is not checked), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsFontValid(Font font);
#' ```
#'
#' @eval .family_seealso("is_font_valid")
#'
#' @examples
#' is_font_valid(get_font_default())
#'
#' @export
is_font_valid <- function(font) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  is_font_valid_(font)
}

#' Unload Font
#'
#' Unload font from GPU memory (VRAM).
#'
#' @param font A font.
#'
#' @return No return value, called for the side effect of freeing the memory used by `font`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadFont(Font font);
#' ```
#'
#' @eval .family_seealso("unload_font")
#'
#' @examplesIf has_display()
#' # load_font() also loads image files as sprite fonts: glyphs on a magenta
#' # background, with the same gap between glyphs as around them, starting
#' # with the space character
#' chars <- intToUtf8(32:126, multiple = TRUE)
#' with_window({
#'   sheet <- raylibr_screenshot(function() {
#'     clear_background("magenta")
#'     for (i in seq_along(chars)) {
#'       x <- 4L + ((i - 1L) %% 25L) * 22L
#'       y <- 4L + ((i - 1L) %/% 25L) * 28L
#'       draw_rectangle(x, y, 18L, 24L, "black")
#'       draw_text(chars[i], x + 3L, y + 2L, 20L, "yellow")
#'     }
#'   })
#'   font_file <- tempfile(fileext = ".png")
#'   export_image(sheet, font_file)
#'   font <- load_font(font_file)
#'   img <- raylibr_screenshot(function() {
#'     draw_text_ex(font, "Hello, sprite font!", c(20, 200), 28, 0, "white")
#'   })
#'   unload_font(font)
#'   unload_image(sheet)
#'   unlink(font_file)
#'   img
#' })
#'
#' @export
unload_font <- function(font) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  unload_font_(font)
}

#' Export Font As Code
#'
#' Export font as code file, returns true on success.
#'
#' @param font A font.
#' @param file_name A string.
#'
#' @return `TRUE` if `font` was exported successfully as a C code header file to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportFontAsCode(Font font, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_font_as_code")
#'
#' @examplesIf has_display()
#' with_window({
#'   # A sprite font with the letters A to Z (see load_font_from_image())
#'   sheet <- raylibr_screenshot(function() {
#'     clear_background("magenta")
#'     for (i in 1:26) {
#'       x <- 4L + (i - 1L) * 22L
#'       draw_rectangle(x, 4L, 18L, 24L, "black")
#'       draw_text(LETTERS[i], x + 3L, 6L, 20L, "yellow")
#'     }
#'   })
#'   font <- load_font_from_image(sheet, "magenta", 65L)
#'   # Write the font as C code, to embed it in a C program
#'   header <- tempfile(fileext = ".h")
#'   export_font_as_code(font, header)
#'   code <- readLines(header)
#'   unload_font(font)
#'   unload_image(sheet)
#'   unlink(header)
#'   head(code, 12)
#' })
#'
#' @export
export_font_as_code <- function(font, file_name) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_font_as_code_(font, file_name)
}

#' Draw Fps
#'
#' Draw current FPS.
#'
#' @param pos_x An integer.
#' @param pos_y An integer.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawFPS(int posX, int posY);
#' ```
#'
#' @eval .family_seealso("draw_fps")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_fps(100L, 100L))
#'
#' @export
draw_fps <- function(pos_x = 10L, pos_y = 10L) {
  lens <- c(length(pos_x), length(pos_y))
  if (any(lens > 1)) {
    n <- max(lens)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    return(draw_fps_vectorized_(pos_x, pos_y))
  }
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  draw_fps_(pos_x, pos_y)
}

#' Draw Text
#'
#' Draw text (using default font).
#'
#' @param text A string.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param font_size An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawText(const char * text, int posX, int posY, int fontSize, Color color);
#' ```
#'
#' @eval .family_seealso("draw_text")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() draw_text("Hello", 100L, 100L, 30L, "red"))
#'
#' @export
draw_text <- function(text, pos_x, pos_y, font_size, color = "black") {
  lens <- c(length(text), length(pos_x), length(pos_y), length(font_size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    text <- rep(text, length.out = n)
    pos_x <- rep(pos_x, length.out = n)
    pos_y <- rep(pos_y, length.out = n)
    font_size <- rep(font_size, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_text_vectorized_(text, pos_x, pos_y, font_size, color))
  }
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(font_size)) abort(paste0('`font_size` must be an integer, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_text_(text, pos_x, pos_y, font_size, color)
}

#' Draw Text Ex
#'
#' Draw text using font and additional parameters.
#'
#' @param font A font.
#' @param text A string.
#' @param position A numeric vector of length 2.
#' @param font_size A number.
#' @param spacing A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextEx(Font font, const char * text, Vector2 position, float fontSize, float spacing, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_text_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_text_ex(get_font_default(), "Hello, raylibr!", c(60, 100), 32.0, 2.0, "darkblue")
#' })
#'
#' @export
draw_text_ex <- function(font, text, position, font_size, spacing, tint) {
  lens <- c(.struct_len(font), length(text), .vec_len(position), length(font_size), length(spacing), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    font <- .struct_recycle(font, n)
    text <- rep(text, length.out = n)
    position <- .vec_recycle(position, n, 2)
    font_size <- rep(font_size, length.out = n)
    spacing <- rep(spacing, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_text_ex_vectorized_(font, text, position, font_size, spacing, tint))
  }
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(font_size)) abort(paste0('`font_size` must be a number, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_text_ex_(font, text, position, font_size, spacing, tint)
}

#' Draw Text Pro
#'
#' Draw text using Font and pro parameters (rotation).
#'
#' @param font A font.
#' @param text A string.
#' @param position A numeric vector of length 2.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param font_size A number.
#' @param spacing A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextPro(Font font, const char * text, Vector2 position, Vector2 origin, float rotation, float fontSize, float spacing, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_text_pro")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_text_pro(get_font_default(), "Rotated text", c(320, 240), c(60, 12), 45.0, 24.0, 1.0, "navy")
#' })
#'
#' @export
draw_text_pro <- function(font, text, position, origin, rotation, font_size, spacing, tint) {
  lens <- c(.struct_len(font), length(text), .vec_len(position), .vec_len(origin), length(rotation), length(font_size), length(spacing), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    font <- .struct_recycle(font, n)
    text <- rep(text, length.out = n)
    position <- .vec_recycle(position, n, 2)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    font_size <- rep(font_size, length.out = n)
    spacing <- rep(spacing, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_text_pro_vectorized_(font, text, position, origin, rotation, font_size, spacing, tint))
  }
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_float(font_size)) abort(paste0('`font_size` must be a number, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_text_pro_(font, text, position, origin, rotation, font_size, spacing, tint)
}

#' Draw Text Codepoint
#'
#' Draw one character (codepoint).
#'
#' @param font A font.
#' @param codepoint An integer.
#' @param position A numeric vector of length 2.
#' @param font_size A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTextCodepoint(Font font, int codepoint, Vector2 position, float fontSize, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_text_codepoint")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   draw_text_codepoint(get_font_default(), 65L, c(100, 100), 64.0, "darkblue")  # 65 = 'A'
#'   draw_text_codepoint(get_font_default(), 66L, c(180, 100), 64.0, "coral")     # 66 = 'B'
#' })
#'
#' @export
draw_text_codepoint <- function(font, codepoint, position, font_size, tint) {
  lens <- c(.struct_len(font), length(codepoint), .vec_len(position), length(font_size), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    font <- .struct_recycle(font, n)
    codepoint <- rep(codepoint, length.out = n)
    position <- .vec_recycle(position, n, 2)
    font_size <- rep(font_size, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_text_codepoint_vectorized_(font, codepoint, position, font_size, tint))
  }
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_int(codepoint)) abort(paste0('`codepoint` must be an integer, not ', friendly_typeof(codepoint), '.'), call = NULL)
  if (!is_vector_2(position)) abort(paste0('`position` must be a numeric vector of length 2, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(font_size)) abort(paste0('`font_size` must be a number, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_text_codepoint_(font, codepoint, position, font_size, tint)
}

#' Set Text Line Spacing
#'
#' Set vertical line spacing when drawing with line-breaks.
#'
#' @param spacing An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetTextLineSpacing(int spacing);
#' ```
#'
#' @eval .family_seealso("set_text_line_spacing")
#'
#' @examples
#' set_text_line_spacing(0L)
#'
#' @export
set_text_line_spacing <- function(spacing) {
  if (!is_int(spacing)) abort(paste0('`spacing` must be an integer, not ', friendly_typeof(spacing), '.'), call = NULL)
  set_text_line_spacing_(spacing)
}

#' Measure Text
#'
#' Measure string width for default font.
#'
#' @param text A string.
#' @param font_size An integer.
#'
#' @return A single integer: the width in pixels of `text` when rendered with the default font at `font_size`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int MeasureText(const char * text, int fontSize);
#' ```
#'
#' @eval .family_seealso("measure_text")
#'
#' @examplesIf has_display()
#' with_window({
#'   measure_text("Hello, raylibr!", 20L)
#' })
#'
#' @export
measure_text <- function(text, font_size) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(font_size)) abort(paste0('`font_size` must be an integer, not ', friendly_typeof(font_size), '.'), call = NULL)
  measure_text_(text, font_size)
}

#' Measure Text Ex
#'
#' Measure string size for Font.
#'
#' @param font A font.
#' @param text A string.
#' @param font_size A number.
#' @param spacing A number.
#'
#' @return A numeric vector of length 2 (x, y): the width and height in pixels of the bounding box of `text` rendered with `font` at `font_size` and character `spacing`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Vector2 MeasureTextEx(Font font, const char * text, float fontSize, float spacing);
#' ```
#'
#' @eval .family_seealso("measure_text_ex")
#'
#' @examplesIf has_display()
#' with_window({
#'   measure_text_ex(get_font_default(), "Hello, raylibr!", 20.0, 1.0)
#' })
#'
#' @export
measure_text_ex <- function(font, text, font_size, spacing) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_float(font_size)) abort(paste0('`font_size` must be a number, not ', friendly_typeof(font_size), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  measure_text_ex_(font, text, font_size, spacing)
}

#' Get Glyph Index
#'
#' Get glyph index position in font for a codepoint (unicode character), fallback to '?' if not found.
#'
#' @param font A font.
#' @param codepoint An integer.
#'
#' @return A single integer: the index of `codepoint` in `font`'s glyph array, or the index of the fallback '?' glyph if `codepoint` is not in the font.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetGlyphIndex(Font font, int codepoint);
#' ```
#'
#' @eval .family_seealso("get_glyph_index")
#'
#' @examplesIf has_display()
#' with_window({
#'   get_glyph_index(get_font_default(), 65L)  # codepoint 65 = 'A'
#' })
#'
#' @export
get_glyph_index <- function(font, codepoint) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_int(codepoint)) abort(paste0('`codepoint` must be an integer, not ', friendly_typeof(codepoint), '.'), call = NULL)
  get_glyph_index_(font, codepoint)
}

#' Get Glyph Info
#'
#' Get glyph font info data for a codepoint (unicode character), fallback to '?' if not found.
#'
#' @param font A font.
#' @param codepoint An integer.
#'
#' @return An object of class `glyph_info` with fields `value`, `offset_x`, `offset_y`, `advance_x`, and `image`: metrics and bitmap for the glyph corresponding to `codepoint` in `font`, or the fallback '?' glyph if not found.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' GlyphInfo GetGlyphInfo(Font font, int codepoint);
#' ```
#'
#' @eval .family_seealso("get_glyph_info")
#'
#' @examplesIf has_display()
#' with_window({
#'   gi <- get_glyph_info(get_font_default(), 65L)  # codepoint 65 = 'A'
#'   c(value = gi$value, advance_x = gi$advance_x)
#' })
#'
#' @export
get_glyph_info <- function(font, codepoint) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_int(codepoint)) abort(paste0('`codepoint` must be an integer, not ', friendly_typeof(codepoint), '.'), call = NULL)
  get_glyph_info_(font, codepoint)
}

#' Get Glyph Atlas Rec
#'
#' Get glyph rectangle in font atlas for a codepoint (unicode character), fallback to '?' if not found.
#'
#' @param font A font.
#' @param codepoint An integer.
#'
#' @return An object of class `rectangle` with fields `x`, `y`, `width`, and `height`: the region in the font atlas texture where the glyph for `codepoint` is stored, or the region for '?' if `codepoint` is not in the font.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Rectangle GetGlyphAtlasRec(Font font, int codepoint);
#' ```
#'
#' @eval .family_seealso("get_glyph_atlas_rec")
#'
#' @examplesIf has_display()
#' with_window({
#'   get_glyph_atlas_rec(get_font_default(), 65L)  # codepoint 65 = 'A'
#' })
#'
#' @export
get_glyph_atlas_rec <- function(font, codepoint) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  if (!is_int(codepoint)) abort(paste0('`codepoint` must be an integer, not ', friendly_typeof(codepoint), '.'), call = NULL)
  get_glyph_atlas_rec_(font, codepoint)
}

#' Get Codepoint Count
#'
#' Get total number of codepoints in a UTF-8 encoded string.
#'
#' @param text A string.
#'
#' @return A single integer: the number of Unicode codepoints (characters) in the UTF-8 encoded string `text`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int GetCodepointCount(const char * text);
#' ```
#'
#' @eval .family_seealso("get_codepoint_count")
#'
#' @examples
#' get_codepoint_count("hello")
#' get_codepoint_count("café")
#'
#' @export
get_codepoint_count <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  get_codepoint_count_(text)
}

#' Text Is Equal
#'
#' Check if two text strings are equal.
#'
#' @param text1 A string.
#' @param text2 A string.
#'
#' @return `TRUE` if `text1` and `text2` are identical (case-sensitive), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool TextIsEqual(const char * text1, const char * text2);
#' ```
#'
#' @eval .family_seealso("text_is_equal")
#'
#' @examples
#' text_is_equal("raylib", "raylib")
#' text_is_equal("raylib", "Raylib")
#'
#' @export
text_is_equal <- function(text1, text2) {
  if (!is_const_char_pointer(text1)) abort(paste0('`text1` must be a string, not ', friendly_typeof(text1), '.'), call = NULL)
  if (!is_const_char_pointer(text2)) abort(paste0('`text2` must be a string, not ', friendly_typeof(text2), '.'), call = NULL)
  text_is_equal_(text1, text2)
}

#' Text Length
#'
#' Get text length, checks for '\0' ending.
#'
#' @param text A string.
#'
#' @return A single integer: the number of bytes in `text` up to (but not including) the null terminator.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' unsigned int TextLength(const char * text);
#' ```
#'
#' @eval .family_seealso("text_length")
#'
#' @examples
#' text_length("hello")
#' text_length("")
#'
#' @export
text_length <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_length_(text)
}

#' Text Subtext
#'
#' Get a piece of a text string.
#'
#' @param text A string.
#' @param position An integer.
#' @param length An integer.
#'
#' @return A single string: the substring of `text` starting at byte `position` with `length` bytes.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * TextSubtext(const char * text, int position, int length);
#' ```
#'
#' @eval .family_seealso("text_subtext")
#'
#' @examples
#' text_subtext("hello world", 6L, 5L)
#'
#' @export
text_subtext <- function(text, position, length) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(position)) abort(paste0('`position` must be an integer, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_int(length)) abort(paste0('`length` must be an integer, not ', friendly_typeof(length), '.'), call = NULL)
  text_subtext_(text, position, length)
}

#' Text Remove Spaces
#'
#' Remove text spaces, concat words.
#'
#' @param text A string.
#'
#' @return A single string: `text` with all space characters removed and the remaining words concatenated.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' const char * TextRemoveSpaces(const char * text);
#' ```
#'
#' @eval .family_seealso("text_remove_spaces")
#'
#' @examples
#' text_remove_spaces("hello world foo")
#'
#' @export
text_remove_spaces <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_remove_spaces_(text)
}

#' Get Text Between
#'
#' Get text between two strings.
#'
#' @param text A string.
#' @param begin A string.
#' @param end A string.
#'
#' @return A single string: the substring of `text` found between the first occurrence of `begin` and the next occurrence of `end`, or an empty string if the delimiters are not found.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * GetTextBetween(const char * text, const char * begin, const char * end);
#' ```
#'
#' @eval .family_seealso("get_text_between")
#'
#' @examples
#' get_text_between("say [hello] world", "[", "]")
#'
#' @export
get_text_between <- function(text, begin, end) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(begin)) abort(paste0('`begin` must be a string, not ', friendly_typeof(begin), '.'), call = NULL)
  if (!is_const_char_pointer(end)) abort(paste0('`end` must be a string, not ', friendly_typeof(end), '.'), call = NULL)
  get_text_between_(text, begin, end)
}

#' Text Replace
#'
#' Replace text string with new string.
#'
#' @param text A string.
#' @param search A string.
#' @param replacement A string.
#'
#' @return A single string: `text` with the first occurrence of `search` replaced by `replacement`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextReplace(const char * text, const char * search, const char * replacement);
#' ```
#'
#' @eval .family_seealso("text_replace")
#'
#' @examples
#' text_replace("hello world", "world", "raylib")
#'
#' @export
text_replace <- function(text, search, replacement) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(search)) abort(paste0('`search` must be a string, not ', friendly_typeof(search), '.'), call = NULL)
  if (!is_const_char_pointer(replacement)) abort(paste0('`replacement` must be a string, not ', friendly_typeof(replacement), '.'), call = NULL)
  text_replace_(text, search, replacement)
}

#' Text Replace Alloc
#'
#' Replace text string with new string, memory must be MemFree().
#'
#' @param text A string.
#' @param search A string.
#' @param replacement A string.
#'
#' @return A single string: a new string with every occurrence of `search` in `text` replaced by `replacement`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextReplaceAlloc(const char * text, const char * search, const char * replacement);
#' ```
#'
#' @eval .family_seealso("text_replace_alloc")
#'
#' @examples
#' # Same result as text_replace(); in C, the result is newly allocated memory
#' text_replace_alloc("one fish, two fish", "fish", "cat")
#'
#' @export
text_replace_alloc <- function(text, search, replacement) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(search)) abort(paste0('`search` must be a string, not ', friendly_typeof(search), '.'), call = NULL)
  if (!is_const_char_pointer(replacement)) abort(paste0('`replacement` must be a string, not ', friendly_typeof(replacement), '.'), call = NULL)
  text_replace_alloc_(text, search, replacement)
}

#' Text Replace Between
#'
#' Replace text between two specific strings.
#'
#' @param text A string.
#' @param begin A string.
#' @param end A string.
#' @param replacement A string.
#'
#' @return A single string: `text` with the content between the first occurrence of `begin` and the following occurrence of `end` replaced by `replacement`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextReplaceBetween(const char * text, const char * begin, const char * end, const char * replacement);
#' ```
#'
#' @eval .family_seealso("text_replace_between")
#'
#' @examples
#' text_replace_between("say [HELLO] world", "[", "]", "HI")
#'
#' @export
text_replace_between <- function(text, begin, end, replacement) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(begin)) abort(paste0('`begin` must be a string, not ', friendly_typeof(begin), '.'), call = NULL)
  if (!is_const_char_pointer(end)) abort(paste0('`end` must be a string, not ', friendly_typeof(end), '.'), call = NULL)
  if (!is_const_char_pointer(replacement)) abort(paste0('`replacement` must be a string, not ', friendly_typeof(replacement), '.'), call = NULL)
  text_replace_between_(text, begin, end, replacement)
}

#' Text Replace Between Alloc
#'
#' Replace text between two specific strings, memory must be MemFree().
#'
#' @param text A string.
#' @param begin A string.
#' @param end A string.
#' @param replacement A string.
#'
#' @return A single string: a new string with the content of `text` between the first occurrence of `begin` and the following occurrence of `end` replaced by `replacement`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextReplaceBetweenAlloc(const char * text, const char * begin, const char * end, const char * replacement);
#' ```
#'
#' @eval .family_seealso("text_replace_between_alloc")
#'
#' @examples
#' # Same result as text_replace_between(); in C, the result is newly allocated memory
#' text_replace_between_alloc("say [HELLO] world", "[", "]", "HI")
#'
#' @export
text_replace_between_alloc <- function(text, begin, end, replacement) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(begin)) abort(paste0('`begin` must be a string, not ', friendly_typeof(begin), '.'), call = NULL)
  if (!is_const_char_pointer(end)) abort(paste0('`end` must be a string, not ', friendly_typeof(end), '.'), call = NULL)
  if (!is_const_char_pointer(replacement)) abort(paste0('`replacement` must be a string, not ', friendly_typeof(replacement), '.'), call = NULL)
  text_replace_between_alloc_(text, begin, end, replacement)
}

#' Text Insert
#'
#' Insert text in a defined byte position.
#'
#' @param text A string.
#' @param insert A string.
#' @param position An integer.
#'
#' @return A single string: a new string with `insert` spliced into `text` at byte position `position` (uses an internal static buffer; overwritten by subsequent calls).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextInsert(const char * text, const char * insert, int position);
#' ```
#'
#' @eval .family_seealso("text_insert")
#'
#' @examples
#' text_insert("hello world", ", dear", 5L)
#'
#' @export
text_insert <- function(text, insert, position) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(insert)) abort(paste0('`insert` must be a string, not ', friendly_typeof(insert), '.'), call = NULL)
  if (!is_int(position)) abort(paste0('`position` must be an integer, not ', friendly_typeof(position), '.'), call = NULL)
  text_insert_(text, insert, position)
}

#' Text Insert Alloc
#'
#' Insert text in a defined byte position, memory must be MemFree().
#'
#' @param text A string.
#' @param insert A string.
#' @param position An integer.
#'
#' @return A single string: a new string with `insert` spliced into `text` at byte position `position`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextInsertAlloc(const char * text, const char * insert, int position);
#' ```
#'
#' @eval .family_seealso("text_insert_alloc")
#'
#' @examples
#' # Same result as text_insert(); in C, the result is newly allocated memory
#' text_insert_alloc("hello world", ", dear", 5L)
#'
#' @export
text_insert_alloc <- function(text, insert, position) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(insert)) abort(paste0('`insert` must be a string, not ', friendly_typeof(insert), '.'), call = NULL)
  if (!is_int(position)) abort(paste0('`position` must be an integer, not ', friendly_typeof(position), '.'), call = NULL)
  text_insert_alloc_(text, insert, position)
}

#' Text Find Index
#'
#' Find first text occurrence within a string, -1 if not found.
#'
#' @param text A string.
#' @param search A string.
#'
#' @return A single integer: the byte offset of the first occurrence of `search` in `text`, or -1 if not found.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int TextFindIndex(const char * text, const char * search);
#' ```
#'
#' @eval .family_seealso("text_find_index")
#'
#' @examples
#' text_find_index("hello world", "world")
#' text_find_index("hello world", "xyz")
#'
#' @export
text_find_index <- function(text, search) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_const_char_pointer(search)) abort(paste0('`search` must be a string, not ', friendly_typeof(search), '.'), call = NULL)
  text_find_index_(text, search)
}

#' Text To Upper
#'
#' Get upper case version of provided string.
#'
#' @param text A string.
#'
#' @return A single string: `text` converted to upper-case.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextToUpper(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_upper")
#'
#' @examples
#' text_to_upper("hello world")
#'
#' @export
text_to_upper <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_upper_(text)
}

#' Text To Lower
#'
#' Get lower case version of provided string.
#'
#' @param text A string.
#'
#' @return A single string: `text` converted to lower-case.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextToLower(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_lower")
#'
#' @examples
#' text_to_lower("Hello World")
#'
#' @export
text_to_lower <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_lower_(text)
}

#' Text To Pascal
#'
#' Get Pascal case notation version of provided string.
#'
#' @param text A string.
#'
#' @return A single string: `text` converted to PascalCase (each word capitalized).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextToPascal(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_pascal")
#'
#' @examples
#' text_to_pascal("hello world")
#'
#' @export
text_to_pascal <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_pascal_(text)
}

#' Text To Snake
#'
#' Get Snake case notation version of provided string.
#'
#' @param text A string.
#'
#' @return A single string: `text` converted to snake_case (words separated by underscores).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextToSnake(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_snake")
#'
#' @examples
#' text_to_snake("hello world")
#'
#' @export
text_to_snake <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_snake_(text)
}

#' Text To Camel
#'
#' Get Camel case notation version of provided string.
#'
#' @param text A string.
#'
#' @return A single string: `text` converted to camelCase (first word lower-case, subsequent words capitalized).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' char * TextToCamel(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_camel")
#'
#' @examples
#' text_to_camel("hello world")
#'
#' @export
text_to_camel <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_camel_(text)
}

#' Text To Integer
#'
#' Get integer value from text.
#'
#' @param text A string.
#'
#' @return A single integer: the integer value parsed from `text`, or 0 if `text` does not contain a valid integer.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' int TextToInteger(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_integer")
#'
#' @examples
#' text_to_integer("42")
#' text_to_integer("-7")
#'
#' @export
text_to_integer <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_integer_(text)
}

#' Text To Float
#'
#' Get float value from text.
#'
#' @param text A string.
#'
#' @return A single number: the floating-point value parsed from `text`, or 0.0 if `text` does not contain a valid number.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float TextToFloat(const char * text);
#' ```
#'
#' @eval .family_seealso("text_to_float")
#'
#' @examples
#' text_to_float("3.14")
#' text_to_float("-1.5")
#'
#' @export
text_to_float <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  text_to_float_(text)
}

#' Draw Line 3d
#'
#' Draw a line in 3D world space.
#'
#' @param start_pos A numeric vector of length 3.
#' @param end_pos A numeric vector of length 3.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawLine3D(Vector3 startPos, Vector3 endPos, Color color);
#' ```
#'
#' @eval .family_seealso("draw_line_3d")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_line_3d(c(-1, 0, 0), c(1, 0, 0), "red"))
#'
#' @export
draw_line_3d <- function(start_pos, end_pos, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 3)
    end_pos <- .vec_recycle(end_pos, n, 3)
    color <- .color_recycle(color, n)
    return(draw_line_3d_vectorized_(start_pos, end_pos, color))
  }
  if (!is_vector_3(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 3, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_3(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 3, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_line_3d_(start_pos, end_pos, color)
}

#' Draw Point 3d
#'
#' Draw a point in 3D space, actually a small line.
#'
#' @param position A numeric vector of length 3.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPoint3D(Vector3 position, Color color);
#' ```
#'
#' @eval .family_seealso("draw_point_3d")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_point_3d(c(0, 0, 0), "red"))
#'
#' @export
draw_point_3d <- function(position, color) {
  lens <- c(.vec_len(position), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    color <- .color_recycle(color, n)
    return(draw_point_3d_vectorized_(position, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_point_3d_(position, color)
}

#' Draw Circle 3d
#'
#' Draw a circle in 3D world space.
#'
#' @param center A numeric vector of length 3.
#' @param radius A number.
#' @param rotation_axis A numeric vector of length 3.
#' @param rotation_angle A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCircle3D(Vector3 center, float radius, Vector3 rotationAxis, float rotationAngle, Color color);
#' ```
#'
#' @eval .family_seealso("draw_circle_3d")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_circle_3d(c(0, 0, 0), 1.0, c(0, 1, 0), 0.0, "red"))
#'
#' @export
draw_circle_3d <- function(center, radius, rotation_axis, rotation_angle, color) {
  lens <- c(.vec_len(center), length(radius), .vec_len(rotation_axis), length(rotation_angle), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center <- .vec_recycle(center, n, 3)
    radius <- rep(radius, length.out = n)
    rotation_axis <- .vec_recycle(rotation_axis, n, 3)
    rotation_angle <- rep(rotation_angle, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_circle_3d_vectorized_(center, radius, rotation_axis, rotation_angle, color))
  }
  if (!is_vector_3(center)) abort(paste0('`center` must be a numeric vector of length 3, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_vector_3(rotation_axis)) abort(paste0('`rotation_axis` must be a numeric vector of length 3, not ', friendly_typeof(rotation_axis), '.'), call = NULL)
  if (!is_float(rotation_angle)) abort(paste0('`rotation_angle` must be a number, not ', friendly_typeof(rotation_angle), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_circle_3d_(center, radius, rotation_axis, rotation_angle, color)
}

#' Draw Triangle 3d
#'
#' Draw a color-filled triangle, counter-clockwise vertex order.
#'
#' @param v1 A numeric vector of length 3.
#' @param v2 A numeric vector of length 3.
#' @param v3 A numeric vector of length 3.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawTriangle3D(Vector3 v1, Vector3 v2, Vector3 v3, Color color);
#' ```
#'
#' @eval .family_seealso("draw_triangle_3d")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_triangle_3d(c(-1, 0, 0), c(1, 0, 0), c(0, 1, 0), "red"))
#'
#' @export
draw_triangle_3d <- function(v1, v2, v3, color) {
  lens <- c(.vec_len(v1), .vec_len(v2), .vec_len(v3), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    v1 <- .vec_recycle(v1, n, 3)
    v2 <- .vec_recycle(v2, n, 3)
    v3 <- .vec_recycle(v3, n, 3)
    color <- .color_recycle(color, n)
    return(draw_triangle_3d_vectorized_(v1, v2, v3, color))
  }
  if (!is_vector_3(v1)) abort(paste0('`v1` must be a numeric vector of length 3, not ', friendly_typeof(v1), '.'), call = NULL)
  if (!is_vector_3(v2)) abort(paste0('`v2` must be a numeric vector of length 3, not ', friendly_typeof(v2), '.'), call = NULL)
  if (!is_vector_3(v3)) abort(paste0('`v3` must be a numeric vector of length 3, not ', friendly_typeof(v3), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_triangle_3d_(v1, v2, v3, color)
}

#' Draw Cube
#'
#' Draw cube.
#'
#' @param position A numeric vector of length 3.
#' @param width A number.
#' @param height A number.
#' @param length A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCube(Vector3 position, float width, float height, float length, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cube")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "red"))
#'
#' @export
draw_cube <- function(position, width, height, length, color) {
  lens <- c(.vec_len(position), length(width), length(height), length(length), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    length <- rep(length, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_cube_vectorized_(position, width, height, length, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(width)) abort(paste0('`width` must be a number, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_float(length)) abort(paste0('`length` must be a number, not ', friendly_typeof(length), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cube_(position, width, height, length, color)
}

#' Draw Cube V
#'
#' Draw cube (Vector version).
#'
#' @param position A numeric vector of length 3.
#' @param size A numeric vector of length 3.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCubeV(Vector3 position, Vector3 size, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cube_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cube_v(c(0, 0, 0), c(2, 2, 2), "red"))
#'
#' @export
draw_cube_v <- function(position, size, color) {
  lens <- c(.vec_len(position), .vec_len(size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    size <- .vec_recycle(size, n, 3)
    color <- .color_recycle(color, n)
    return(draw_cube_v_vectorized_(position, size, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_3(size)) abort(paste0('`size` must be a numeric vector of length 3, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cube_v_(position, size, color)
}

#' Draw Cube Wires
#'
#' Draw cube wires.
#'
#' @param position A numeric vector of length 3.
#' @param width A number.
#' @param height A number.
#' @param length A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCubeWires(Vector3 position, float width, float height, float length, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cube_wires")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cube_wires(c(0, 0, 0), 2.0, 2.0, 2.0, "red"))
#'
#' @export
draw_cube_wires <- function(position, width, height, length, color) {
  lens <- c(.vec_len(position), length(width), length(height), length(length), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    width <- rep(width, length.out = n)
    height <- rep(height, length.out = n)
    length <- rep(length, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_cube_wires_vectorized_(position, width, height, length, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(width)) abort(paste0('`width` must be a number, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_float(length)) abort(paste0('`length` must be a number, not ', friendly_typeof(length), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cube_wires_(position, width, height, length, color)
}

#' Draw Cube Wires V
#'
#' Draw cube wires (Vector version).
#'
#' @param position A numeric vector of length 3.
#' @param size A numeric vector of length 3.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCubeWiresV(Vector3 position, Vector3 size, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cube_wires_v")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cube_wires_v(c(0, 0, 0), c(2, 2, 2), "red"))
#'
#' @export
draw_cube_wires_v <- function(position, size, color) {
  lens <- c(.vec_len(position), .vec_len(size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    size <- .vec_recycle(size, n, 3)
    color <- .color_recycle(color, n)
    return(draw_cube_wires_v_vectorized_(position, size, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_3(size)) abort(paste0('`size` must be a numeric vector of length 3, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cube_wires_v_(position, size, color)
}

#' Draw Sphere
#'
#' Draw sphere.
#'
#' @param center_pos A numeric vector of length 3.
#' @param radius A number.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSphere(Vector3 centerPos, float radius, Color color);
#' ```
#'
#' @eval .family_seealso("draw_sphere")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_sphere(c(0, 0, 0), 1.0, "red"))
#'
#' @export
draw_sphere <- function(center_pos, radius, color) {
  lens <- c(.vec_len(center_pos), length(radius), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_pos <- .vec_recycle(center_pos, n, 3)
    radius <- rep(radius, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_sphere_vectorized_(center_pos, radius, color))
  }
  if (!is_vector_3(center_pos)) abort(paste0('`center_pos` must be a numeric vector of length 3, not ', friendly_typeof(center_pos), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_sphere_(center_pos, radius, color)
}

#' Draw Sphere Ex
#'
#' Draw sphere with defined rings and slices.
#'
#' @param center_pos A numeric vector of length 3.
#' @param radius A number.
#' @param rings An integer.
#' @param slices An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSphereEx(Vector3 centerPos, float radius, int rings, int slices, Color color);
#' ```
#'
#' @eval .family_seealso("draw_sphere_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_sphere_ex(c(0, 0, 0), 1.0, 16L, 16L, "red"))
#'
#' @export
draw_sphere_ex <- function(center_pos, radius, rings, slices, color) {
  lens <- c(.vec_len(center_pos), length(radius), length(rings), length(slices), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_pos <- .vec_recycle(center_pos, n, 3)
    radius <- rep(radius, length.out = n)
    rings <- rep(rings, length.out = n)
    slices <- rep(slices, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_sphere_ex_vectorized_(center_pos, radius, rings, slices, color))
  }
  if (!is_vector_3(center_pos)) abort(paste0('`center_pos` must be a numeric vector of length 3, not ', friendly_typeof(center_pos), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_int(rings)) abort(paste0('`rings` must be an integer, not ', friendly_typeof(rings), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_sphere_ex_(center_pos, radius, rings, slices, color)
}

#' Draw Sphere Wires
#'
#' Draw sphere wires.
#'
#' @param center_pos A numeric vector of length 3.
#' @param radius A number.
#' @param rings An integer.
#' @param slices An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawSphereWires(Vector3 centerPos, float radius, int rings, int slices, Color color);
#' ```
#'
#' @eval .family_seealso("draw_sphere_wires")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_sphere_wires(c(0, 0, 0), 1.0, 16L, 16L, "red"))
#'
#' @export
draw_sphere_wires <- function(center_pos, radius, rings, slices, color) {
  lens <- c(.vec_len(center_pos), length(radius), length(rings), length(slices), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_pos <- .vec_recycle(center_pos, n, 3)
    radius <- rep(radius, length.out = n)
    rings <- rep(rings, length.out = n)
    slices <- rep(slices, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_sphere_wires_vectorized_(center_pos, radius, rings, slices, color))
  }
  if (!is_vector_3(center_pos)) abort(paste0('`center_pos` must be a numeric vector of length 3, not ', friendly_typeof(center_pos), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_int(rings)) abort(paste0('`rings` must be an integer, not ', friendly_typeof(rings), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_sphere_wires_(center_pos, radius, rings, slices, color)
}

#' Draw Cylinder
#'
#' Draw a cylinder/cone.
#'
#' @param position A numeric vector of length 3.
#' @param radius_top A number.
#' @param radius_bottom A number.
#' @param height A number.
#' @param slices An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCylinder(Vector3 position, float radiusTop, float radiusBottom, float height, int sides, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cylinder")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cylinder(c(0, 0, 0), 1.0, 1.0, 2.0, 16L, "red"))
#'
#' @export
draw_cylinder <- function(position, radius_top, radius_bottom, height, slices, color) {
  lens <- c(.vec_len(position), length(radius_top), length(radius_bottom), length(height), length(slices), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    radius_top <- rep(radius_top, length.out = n)
    radius_bottom <- rep(radius_bottom, length.out = n)
    height <- rep(height, length.out = n)
    slices <- rep(slices, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_cylinder_vectorized_(position, radius_top, radius_bottom, height, slices, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(radius_top)) abort(paste0('`radius_top` must be a number, not ', friendly_typeof(radius_top), '.'), call = NULL)
  if (!is_float(radius_bottom)) abort(paste0('`radius_bottom` must be a number, not ', friendly_typeof(radius_bottom), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cylinder_(position, radius_top, radius_bottom, height, slices, color)
}

#' Draw Cylinder Ex
#'
#' Draw a cylinder with base at startPos and top at endPos.
#'
#' @param start_pos A numeric vector of length 3.
#' @param end_pos A numeric vector of length 3.
#' @param start_radius A number.
#' @param end_radius A number.
#' @param sides An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCylinderEx(Vector3 startPos, Vector3 endPos, float startRadius, float endRadius, int sides, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cylinder_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cylinder_ex(c(-1, 0, 0), c(1, 0, 0), 1.0, 1.0, 16L, "red"))
#'
#' @export
draw_cylinder_ex <- function(start_pos, end_pos, start_radius, end_radius, sides, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(start_radius), length(end_radius), length(sides), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 3)
    end_pos <- .vec_recycle(end_pos, n, 3)
    start_radius <- rep(start_radius, length.out = n)
    end_radius <- rep(end_radius, length.out = n)
    sides <- rep(sides, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_cylinder_ex_vectorized_(start_pos, end_pos, start_radius, end_radius, sides, color))
  }
  if (!is_vector_3(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 3, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_3(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 3, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(start_radius)) abort(paste0('`start_radius` must be a number, not ', friendly_typeof(start_radius), '.'), call = NULL)
  if (!is_float(end_radius)) abort(paste0('`end_radius` must be a number, not ', friendly_typeof(end_radius), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cylinder_ex_(start_pos, end_pos, start_radius, end_radius, sides, color)
}

#' Draw Cylinder Wires
#'
#' Draw a cylinder/cone wires.
#'
#' @param position A numeric vector of length 3.
#' @param radius_top A number.
#' @param radius_bottom A number.
#' @param height A number.
#' @param slices An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCylinderWires(Vector3 position, float radiusTop, float radiusBottom, float height, int sides, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cylinder_wires")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cylinder_wires(c(0, 0, 0), 1.0, 1.0, 2.0, 16L, "red"))
#'
#' @export
draw_cylinder_wires <- function(position, radius_top, radius_bottom, height, slices, color) {
  lens <- c(.vec_len(position), length(radius_top), length(radius_bottom), length(height), length(slices), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    position <- .vec_recycle(position, n, 3)
    radius_top <- rep(radius_top, length.out = n)
    radius_bottom <- rep(radius_bottom, length.out = n)
    height <- rep(height, length.out = n)
    slices <- rep(slices, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_cylinder_wires_vectorized_(position, radius_top, radius_bottom, height, slices, color))
  }
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(radius_top)) abort(paste0('`radius_top` must be a number, not ', friendly_typeof(radius_top), '.'), call = NULL)
  if (!is_float(radius_bottom)) abort(paste0('`radius_bottom` must be a number, not ', friendly_typeof(radius_bottom), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cylinder_wires_(position, radius_top, radius_bottom, height, slices, color)
}

#' Draw Cylinder Wires Ex
#'
#' Draw a cylinder wires with base at startPos and top at endPos.
#'
#' @param start_pos A numeric vector of length 3.
#' @param end_pos A numeric vector of length 3.
#' @param start_radius A number.
#' @param end_radius A number.
#' @param sides An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCylinderWiresEx(Vector3 startPos, Vector3 endPos, float startRadius, float endRadius, int sides, Color color);
#' ```
#'
#' @eval .family_seealso("draw_cylinder_wires_ex")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_cylinder_wires_ex(
#'                                      c(-1, 0, 0),
#'                                      c(1, 0, 0),
#'                                      1.0,
#'                                      1.0,
#'                                      16L,
#'                                      "red"
#'                                    ))
#'
#' @export
draw_cylinder_wires_ex <- function(start_pos, end_pos, start_radius, end_radius, sides, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(start_radius), length(end_radius), length(sides), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 3)
    end_pos <- .vec_recycle(end_pos, n, 3)
    start_radius <- rep(start_radius, length.out = n)
    end_radius <- rep(end_radius, length.out = n)
    sides <- rep(sides, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_cylinder_wires_ex_vectorized_(start_pos, end_pos, start_radius, end_radius, sides, color))
  }
  if (!is_vector_3(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 3, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_3(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 3, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(start_radius)) abort(paste0('`start_radius` must be a number, not ', friendly_typeof(start_radius), '.'), call = NULL)
  if (!is_float(end_radius)) abort(paste0('`end_radius` must be a number, not ', friendly_typeof(end_radius), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_cylinder_wires_ex_(start_pos, end_pos, start_radius, end_radius, sides, color)
}

#' Draw Capsule
#'
#' Draw a capsule with the center of its sphere caps at startPos and endPos.
#'
#' @param start_pos A numeric vector of length 3.
#' @param end_pos A numeric vector of length 3.
#' @param radius A number.
#' @param slices An integer.
#' @param rings An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCapsule(Vector3 startPos, Vector3 endPos, float radius, int rings, int slices, Color color);
#' ```
#'
#' @eval .family_seealso("draw_capsule")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_capsule(c(-1, 0, 0), c(1, 0, 0), 1.0, 16L, 16L, "red"))
#'
#' @export
draw_capsule <- function(start_pos, end_pos, radius, slices, rings, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(radius), length(slices), length(rings), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 3)
    end_pos <- .vec_recycle(end_pos, n, 3)
    radius <- rep(radius, length.out = n)
    slices <- rep(slices, length.out = n)
    rings <- rep(rings, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_capsule_vectorized_(start_pos, end_pos, radius, slices, rings, color))
  }
  if (!is_vector_3(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 3, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_3(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 3, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_int(rings)) abort(paste0('`rings` must be an integer, not ', friendly_typeof(rings), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_capsule_(start_pos, end_pos, radius, slices, rings, color)
}

#' Draw Capsule Wires
#'
#' Draw capsule wireframe with the center of its sphere caps at startPos and endPos.
#'
#' @param start_pos A numeric vector of length 3.
#' @param end_pos A numeric vector of length 3.
#' @param radius A number.
#' @param slices An integer.
#' @param rings An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawCapsuleWires(Vector3 startPos, Vector3 endPos, float radius, int rings, int slices, Color color);
#' ```
#'
#' @eval .family_seealso("draw_capsule_wires")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_capsule_wires(
#'                                      c(-1, 0, 0),
#'                                      c(1, 0, 0),
#'                                      1.0,
#'                                      16L,
#'                                      16L,
#'                                      "red"
#'                                    ))
#'
#' @export
draw_capsule_wires <- function(start_pos, end_pos, radius, slices, rings, color) {
  lens <- c(.vec_len(start_pos), .vec_len(end_pos), length(radius), length(slices), length(rings), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    start_pos <- .vec_recycle(start_pos, n, 3)
    end_pos <- .vec_recycle(end_pos, n, 3)
    radius <- rep(radius, length.out = n)
    slices <- rep(slices, length.out = n)
    rings <- rep(rings, length.out = n)
    color <- .color_recycle(color, n)
    return(draw_capsule_wires_vectorized_(start_pos, end_pos, radius, slices, rings, color))
  }
  if (!is_vector_3(start_pos)) abort(paste0('`start_pos` must be a numeric vector of length 3, not ', friendly_typeof(start_pos), '.'), call = NULL)
  if (!is_vector_3(end_pos)) abort(paste0('`end_pos` must be a numeric vector of length 3, not ', friendly_typeof(end_pos), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_int(rings)) abort(paste0('`rings` must be an integer, not ', friendly_typeof(rings), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_capsule_wires_(start_pos, end_pos, radius, slices, rings, color)
}

#' Draw Plane
#'
#' Draw a plane XZ.
#'
#' @param center_pos A numeric vector of length 3.
#' @param size A numeric vector of length 2.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawPlane(Vector3 centerPos, Vector2 size, Color color);
#' ```
#'
#' @eval .family_seealso("draw_plane")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_plane(c(0, 0, 0), c(4, 4), "red"))
#'
#' @export
draw_plane <- function(center_pos, size, color) {
  lens <- c(.vec_len(center_pos), .vec_len(size), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    center_pos <- .vec_recycle(center_pos, n, 3)
    size <- .vec_recycle(size, n, 2)
    color <- .color_recycle(color, n)
    return(draw_plane_vectorized_(center_pos, size, color))
  }
  if (!is_vector_3(center_pos)) abort(paste0('`center_pos` must be a numeric vector of length 3, not ', friendly_typeof(center_pos), '.'), call = NULL)
  if (!is_vector_2(size)) abort(paste0('`size` must be a numeric vector of length 2, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_plane_(center_pos, size, color)
}

#' Draw Ray
#'
#' Draw a ray line.
#'
#' @param ray A ray.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawRay(Ray ray, Color color);
#' ```
#'
#' @eval .family_seealso("draw_ray")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   r <- ray(c(-2, 1, 0), c(1, 0, 0))
#'   draw_ray(r, "blue")
#' })
#'
#' @export
draw_ray <- function(ray, color) {
  lens <- c(.struct_len(ray), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    ray <- .struct_recycle(ray, n)
    color <- .color_recycle(color, n)
    return(draw_ray_vectorized_(ray, color))
  }
  if (!is_ray(ray)) abort(paste0('`ray` must be a ray, not ', friendly_typeof(ray), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_ray_(ray, color)
}

#' Draw Grid
#'
#' Draw a grid (centered at (0, 0, 0)).
#'
#' @param slices An integer.
#' @param spacing A number.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawGrid(int slices, float spacing);
#' ```
#'
#' @eval .family_seealso("draw_grid")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() draw_grid(16L, 1.0))
#'
#' @export
draw_grid <- function(slices = 10L, spacing = 1) {
  lens <- c(length(slices), length(spacing))
  if (any(lens > 1)) {
    n <- max(lens)
    slices <- rep(slices, length.out = n)
    spacing <- rep(spacing, length.out = n)
    return(draw_grid_vectorized_(slices, spacing))
  }
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  draw_grid_(slices, spacing)
}

#' Load Model
#'
#' Load model from files (meshes and materials).
#'
#' @param file_name A string.
#'
#' @return An object of class `model`: the model loaded from `file_name` including all meshes and materials, or a model with no meshes if the file could not be loaded. Free it with [unload_model()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Model LoadModel(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_model")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   tmp <- tempfile(fileext = ".obj")
#'   export_mesh(mesh, tmp)
#'   unload_mesh(mesh)
#'   model <- load_model(tmp)
#'   is_model_valid(model)
#'   unload_model(model)
#'   unlink(tmp)
#' })
#'
#' @export
load_model <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_model_(file_name)
}

#' Load Model From Mesh
#'
#' Load model from generated mesh (default material).
#'
#' @param mesh A mesh.
#'
#' @return An object of class `model`: a model built from `mesh` with the default material applied. Free it with [unload_model()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Model LoadModelFromMesh(Mesh mesh);
#' ```
#'
#' @eval .family_seealso("load_model_from_mesh")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 8L, 8L)
#'   # load_model_from_mesh transfers mesh ownership to the model;
#'   # call unload_model() only — not unload_mesh() — to avoid a double-free.
#'   model <- load_model_from_mesh(mesh)
#'   is_model_valid(model)
#'   unload_model(model)
#' })
#'
#' @export
load_model_from_mesh <- function(mesh) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  load_model_from_mesh_(mesh)
}

#' Is Model Valid
#'
#' Check if model is valid (loaded in GPU, VAO/VBOs).
#'
#' @param model A model.
#'
#' @return `TRUE` if `model` is loaded on the GPU (VAO/VBOs initialized), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsModelValid(Model model);
#' ```
#'
#' @eval .family_seealso("is_model_valid")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   model <- load_model_from_mesh(mesh)
#'   is_model_valid(model)
#'   unload_model(model)
#' })
#'
#' @export
is_model_valid <- function(model) {
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  is_model_valid_(model)
}

#' Unload Model
#'
#' Unload model (including meshes) from memory (RAM and/or VRAM).
#'
#' @param model A model.
#'
#' @return No return value, called for the side effect of freeing the memory used by `model`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadModel(Model model);
#' ```
#'
#' @eval .family_seealso("unload_model")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 8L, 8L)
#'   # load_model_from_mesh transfers mesh ownership to the model;
#'   # call unload_model() only — not unload_mesh() — to avoid a double-free.
#'   model <- load_model_from_mesh(mesh)
#'   is_model_valid(model)
#'   unload_model(model)
#' })
#'
#' @export
unload_model <- function(model) {
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  unload_model_(model)
}

#' Get Model Bounding Box
#'
#' Compute model bounding box limits (considers all meshes).
#'
#' @param model A model.
#'
#' @return An object of class `bounding_box` with fields `min` and `max`: the axis-aligned bounding box covering all meshes in `model`, in model space.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' BoundingBox GetModelBoundingBox(Model model);
#' ```
#'
#' @eval .family_seealso("get_model_bounding_box")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 8L, 8L)
#'   model <- load_model_from_mesh(mesh)
#'   bb <- get_model_bounding_box(model)
#'   unload_model(model)
#'   bb
#' })
#'
#' @export
get_model_bounding_box <- function(model) {
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  get_model_bounding_box_(model)
}

#' Draw Model
#'
#' Draw a model (with texture if set).
#'
#' @param model A model.
#' @param position A numeric vector of length 3.
#' @param scale A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawModel(Model model, Vector3 position, float scale, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_model")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   model <- load_model_from_mesh(mesh)
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_model(model, c(0, 0, 0), 1.0, "white")
#'   })
#'   unload_model(model)
#'   img
#' })
#'
#' @export
draw_model <- function(model, position, scale, tint) {
  lens <- c(.struct_len(model), .vec_len(position), length(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    model <- .struct_recycle(model, n)
    position <- .vec_recycle(position, n, 3)
    scale <- rep(scale, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_model_vectorized_(model, position, scale, tint))
  }
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(scale)) abort(paste0('`scale` must be a number, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_model_(model, position, scale, tint)
}

#' Draw Model Ex
#'
#' Draw a model with custom transform.
#'
#' @param model A model.
#' @param position A numeric vector of length 3.
#' @param rotation_axis A numeric vector of length 3.
#' @param rotation_angle A number.
#' @param scale A numeric vector of length 3.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawModelEx(Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_model_ex")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   model <- load_model_from_mesh(mesh)
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_model_ex(model, c(0, 0, 0),
#'       rotation_axis = c(0, 1, 0), rotation_angle = 45.0,
#'       scale = c(1, 1, 1), tint = "white")
#'   })
#'   unload_model(model)
#'   img
#' })
#'
#' @export
draw_model_ex <- function(model, position, rotation_axis, rotation_angle, scale, tint) {
  lens <- c(.struct_len(model), .vec_len(position), .vec_len(rotation_axis), length(rotation_angle), .vec_len(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    model <- .struct_recycle(model, n)
    position <- .vec_recycle(position, n, 3)
    rotation_axis <- .vec_recycle(rotation_axis, n, 3)
    rotation_angle <- rep(rotation_angle, length.out = n)
    scale <- .vec_recycle(scale, n, 3)
    tint <- .color_recycle(tint, n)
    return(draw_model_ex_vectorized_(model, position, rotation_axis, rotation_angle, scale, tint))
  }
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_3(rotation_axis)) abort(paste0('`rotation_axis` must be a numeric vector of length 3, not ', friendly_typeof(rotation_axis), '.'), call = NULL)
  if (!is_float(rotation_angle)) abort(paste0('`rotation_angle` must be a number, not ', friendly_typeof(rotation_angle), '.'), call = NULL)
  if (!is_vector_3(scale)) abort(paste0('`scale` must be a numeric vector of length 3, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_model_ex_(model, position, rotation_axis, rotation_angle, scale, tint)
}

#' Draw Model Wires
#'
#' Draw a model wires (with texture if set).
#'
#' @param model A model.
#' @param position A numeric vector of length 3.
#' @param scale A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawModelWires(Model model, Vector3 position, float scale, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_model_wires")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 8L, 8L)
#'   model <- load_model_from_mesh(mesh)
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_model_wires(model, c(0, 0, 0), 1.0, "green")
#'   })
#'   unload_model(model)
#'   img
#' })
#'
#' @export
draw_model_wires <- function(model, position, scale, tint) {
  lens <- c(.struct_len(model), .vec_len(position), length(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    model <- .struct_recycle(model, n)
    position <- .vec_recycle(position, n, 3)
    scale <- rep(scale, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_model_wires_vectorized_(model, position, scale, tint))
  }
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(scale)) abort(paste0('`scale` must be a number, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_model_wires_(model, position, scale, tint)
}

#' Draw Model Wires Ex
#'
#' Draw a model wires with custom transform.
#'
#' @param model A model.
#' @param position A numeric vector of length 3.
#' @param rotation_axis A numeric vector of length 3.
#' @param rotation_angle A number.
#' @param scale A numeric vector of length 3.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawModelWiresEx(Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_model_wires_ex")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_torus(0.3, 0.8, 8L, 8L)
#'   model <- load_model_from_mesh(mesh)
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_model_wires_ex(model, c(0, 0, 0),
#'       rotation_axis = c(1, 0, 0), rotation_angle = 30.0,
#'       scale = c(1, 1, 1), tint = "gold")
#'   })
#'   unload_model(model)
#'   img
#' })
#'
#' @export
draw_model_wires_ex <- function(model, position, rotation_axis, rotation_angle, scale, tint) {
  lens <- c(.struct_len(model), .vec_len(position), .vec_len(rotation_axis), length(rotation_angle), .vec_len(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    model <- .struct_recycle(model, n)
    position <- .vec_recycle(position, n, 3)
    rotation_axis <- .vec_recycle(rotation_axis, n, 3)
    rotation_angle <- rep(rotation_angle, length.out = n)
    scale <- .vec_recycle(scale, n, 3)
    tint <- .color_recycle(tint, n)
    return(draw_model_wires_ex_vectorized_(model, position, rotation_axis, rotation_angle, scale, tint))
  }
  if (!is_model(model)) abort(paste0('`model` must be a model, not ', friendly_typeof(model), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_3(rotation_axis)) abort(paste0('`rotation_axis` must be a numeric vector of length 3, not ', friendly_typeof(rotation_axis), '.'), call = NULL)
  if (!is_float(rotation_angle)) abort(paste0('`rotation_angle` must be a number, not ', friendly_typeof(rotation_angle), '.'), call = NULL)
  if (!is_vector_3(scale)) abort(paste0('`scale` must be a numeric vector of length 3, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_model_wires_ex_(model, position, rotation_axis, rotation_angle, scale, tint)
}

#' Draw Bounding Box
#'
#' Draw bounding box (wires).
#'
#' @param box A bounding_box.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawBoundingBox(BoundingBox box, Color color);
#' ```
#'
#' @eval .family_seealso("draw_bounding_box")
#'
#' @examplesIf has_display()
#' raylibr_screenshot_3d(function() {
#'   bb <- bounding_box(c(-0.5, 0, -0.5), c(0.5, 1, 0.5))
#'   draw_bounding_box(bb, "red")
#' })
#'
#' @export
draw_bounding_box <- function(box, color) {
  lens <- c(.struct_len(box), .color_len(color))
  if (any(lens > 1)) {
    n <- max(lens)
    box <- .struct_recycle(box, n)
    color <- .color_recycle(color, n)
    return(draw_bounding_box_vectorized_(box, color))
  }
  if (!is_bounding_box(box)) abort(paste0('`box` must be a bounding_box, not ', friendly_typeof(box), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  draw_bounding_box_(box, color)
}

#' Draw Billboard
#'
#' Draw a billboard texture.
#'
#' @param camera A camera_3d.
#' @param texture A texture.
#' @param position A numeric vector of length 3.
#' @param scale A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawBillboard(Camera camera, Texture2D texture, Vector3 position, float scale, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_billboard")
#'
#' @examplesIf has_display()
#' cam <- camera_3d(c(4, 4, 4))
#' with_window({
#'   tex <- load_texture_from_image(gen_image_checked(32L, 32L, 4L, 4L, "orange", "white"))
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_billboard(cam, tex, c(0, 1, 0), 1.0, "white")
#'   })
#'   unload_texture(tex)
#'   img
#' })
#'
#' @export
draw_billboard <- function(camera, texture, position, scale, tint) {
  lens <- c(.struct_len(camera), .struct_len(texture), .vec_len(position), length(scale), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    camera <- .struct_recycle(camera, n)
    texture <- .struct_recycle(texture, n)
    position <- .vec_recycle(position, n, 3)
    scale <- rep(scale, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_billboard_vectorized_(camera, texture, position, scale, tint))
  }
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_float(scale)) abort(paste0('`scale` must be a number, not ', friendly_typeof(scale), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_billboard_(camera, texture, position, scale, tint)
}

#' Draw Billboard Rec
#'
#' Draw a billboard texture defined by rectangle.
#'
#' @param camera A camera_3d.
#' @param texture A texture.
#' @param source A rectangle.
#' @param position A numeric vector of length 3.
#' @param size A numeric vector of length 2.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawBillboardRec(Camera camera, Texture2D texture, Rectangle rec, Vector3 position, Vector2 size, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_billboard_rec")
#'
#' @examplesIf has_display()
#' cam <- camera_3d(c(4, 4, 4))
#' with_window({
#'   tex <- load_texture_from_image(gen_image_checked(32L, 32L, 4L, 4L, "blue", "white"))
#'   src <- rectangle(0, 0, 32, 32)
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_billboard_rec(cam, tex, src, c(0, 1, 0), c(1.0, 1.0), "white")
#'   })
#'   unload_texture(tex)
#'   img
#' })
#'
#' @export
draw_billboard_rec <- function(camera, texture, source, position, size, tint) {
  lens <- c(.struct_len(camera), .struct_len(texture), .struct_len(source), .vec_len(position), .vec_len(size), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    camera <- .struct_recycle(camera, n)
    texture <- .struct_recycle(texture, n)
    source <- .struct_recycle(source, n)
    position <- .vec_recycle(position, n, 3)
    size <- .vec_recycle(size, n, 2)
    tint <- .color_recycle(tint, n)
    return(draw_billboard_rec_vectorized_(camera, texture, source, position, size, tint))
  }
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_rectangle(source)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(source), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_2(size)) abort(paste0('`size` must be a numeric vector of length 2, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_billboard_rec_(camera, texture, source, position, size, tint)
}

#' Draw Billboard Pro
#'
#' Draw a billboard texture defined by source rectangle with scaling and rotation.
#'
#' @param camera A camera_3d.
#' @param texture A texture.
#' @param source A rectangle.
#' @param position A numeric vector of length 3.
#' @param up A numeric vector of length 3.
#' @param size A numeric vector of length 2.
#' @param origin A numeric vector of length 2.
#' @param rotation A number.
#' @param tint A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawBillboardPro(Camera camera, Texture2D texture, Rectangle rec, Vector3 position, Vector3 up, Vector2 size, Vector2 origin, float rotation, Color tint);
#' ```
#'
#' @eval .family_seealso("draw_billboard_pro")
#'
#' @examplesIf has_display()
#' cam <- camera_3d(c(4, 4, 4))
#' with_window({
#'   tex <- load_texture_from_image(gen_image_checked(32L, 32L, 4L, 4L, "green", "white"))
#'   src <- rectangle(0, 0, 32, 32)
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_billboard_pro(cam, tex, src,
#'       position = c(0, 1, 0), up = c(0, 1, 0),
#'       size = c(1.0, 1.0), origin = c(0.0, 0.0),
#'       rotation = 0.0, tint = "white")
#'   })
#'   unload_texture(tex)
#'   img
#' })
#'
#' @export
draw_billboard_pro <- function(camera, texture, source, position, up, size, origin, rotation, tint) {
  lens <- c(.struct_len(camera), .struct_len(texture), .struct_len(source), .vec_len(position), .vec_len(up), .vec_len(size), .vec_len(origin), length(rotation), .color_len(tint))
  if (any(lens > 1)) {
    n <- max(lens)
    camera <- .struct_recycle(camera, n)
    texture <- .struct_recycle(texture, n)
    source <- .struct_recycle(source, n)
    position <- .vec_recycle(position, n, 3)
    up <- .vec_recycle(up, n, 3)
    size <- .vec_recycle(size, n, 2)
    origin <- .vec_recycle(origin, n, 2)
    rotation <- rep(rotation, length.out = n)
    tint <- .color_recycle(tint, n)
    return(draw_billboard_pro_vectorized_(camera, texture, source, position, up, size, origin, rotation, tint))
  }
  if (!is_camera_3d(camera)) abort(paste0('`camera` must be a camera_3d, not ', friendly_typeof(camera), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_rectangle(source)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(source), '.'), call = NULL)
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_3(up)) abort(paste0('`up` must be a numeric vector of length 3, not ', friendly_typeof(up), '.'), call = NULL)
  if (!is_vector_2(size)) abort(paste0('`size` must be a numeric vector of length 2, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_vector_2(origin)) abort(paste0('`origin` must be a numeric vector of length 2, not ', friendly_typeof(origin), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_color(tint)) abort(paste0('`tint` must be a color, not ', friendly_typeof(tint), '.'), call = NULL)
  draw_billboard_pro_(camera, texture, source, position, up, size, origin, rotation, tint)
}

#' Unload Mesh
#'
#' Unload mesh data from CPU and GPU.
#'
#' @param mesh A mesh.
#'
#' @return No return value, called for the side effect of freeing the memory used by `mesh`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadMesh(Mesh mesh);
#' ```
#'
#' @eval .family_seealso("unload_mesh")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
unload_mesh <- function(mesh) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  unload_mesh_(mesh)
}

#' Draw Mesh
#'
#' Draw a 3d mesh with material and transform.
#'
#' @param mesh A mesh.
#' @param material A material.
#' @param transform A 4x4 numeric matrix.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void DrawMesh(Mesh mesh, Material material, Matrix transform);
#' ```
#'
#' @eval .family_seealso("draw_mesh")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 8L, 8L)
#'   mat <- load_material_default()
#'   img <- raylibr_screenshot_3d(function() {
#'     draw_mesh(mesh, mat, matrix_identity())
#'   })
#'   unload_material(mat)
#'   unload_mesh(mesh)
#'   img
#' })
#'
#' @export
draw_mesh <- function(mesh, material, transform) {
  lens <- c(.struct_len(mesh), .struct_len(material), .struct_len(transform))
  if (any(lens > 1)) {
    n <- max(lens)
    mesh <- .struct_recycle(mesh, n)
    material <- .struct_recycle(material, n)
    transform <- .struct_recycle(transform, n)
    return(draw_mesh_vectorized_(mesh, material, transform))
  }
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  if (!is_material(material)) abort(paste0('`material` must be a material, not ', friendly_typeof(material), '.'), call = NULL)
  if (!is_raylib_matrix(transform)) abort(paste0('`transform` must be a 4x4 numeric matrix, not ', friendly_typeof(transform), '.'), call = NULL)
  draw_mesh_(mesh, material, transform)
}

#' Get Mesh Bounding Box
#'
#' Compute mesh bounding box limits.
#'
#' @param mesh A mesh.
#'
#' @return An object of class `bounding_box` with fields `min` and `max`: the axis-aligned bounding box of `mesh` in model space.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' BoundingBox GetMeshBoundingBox(Mesh mesh);
#' ```
#'
#' @eval .family_seealso("get_mesh_bounding_box")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(2.0, 1.0, 0.5)
#'   bb <- get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#'   bb
#' })
#'
#' @export
get_mesh_bounding_box <- function(mesh) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  get_mesh_bounding_box_(mesh)
}

#' Export Mesh
#'
#' Export mesh data to file, returns true on success.
#'
#' @param mesh A mesh.
#' @param file_name A string.
#'
#' @return `TRUE` if `mesh` data was written successfully to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportMesh(Mesh mesh, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_mesh")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   tmp <- tempfile(fileext = ".obj")
#'   export_mesh(mesh, tmp)
#'   file.exists(tmp)
#'   unlink(tmp)
#'   unload_mesh(mesh)
#' })
#'
#' @export
export_mesh <- function(mesh, file_name) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_mesh_(mesh, file_name)
}

#' Export Mesh As Code
#'
#' Export mesh as code file (.h) defining multiple arrays of vertex attributes.
#'
#' @param mesh A mesh.
#' @param file_name A string.
#'
#' @return `TRUE` if `mesh` was exported successfully as a C code header file to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportMeshAsCode(Mesh mesh, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_mesh_as_code")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_plane(2.0, 2.0, 2L, 2L)
#'   tmp <- tempfile(fileext = ".h")
#'   export_mesh_as_code(mesh, tmp)
#'   file.exists(tmp)
#'   unlink(tmp)
#'   unload_mesh(mesh)
#' })
#'
#' @export
export_mesh_as_code <- function(mesh, file_name) {
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_mesh_as_code_(mesh, file_name)
}

#' Gen Mesh Poly
#'
#' Generate polygonal mesh.
#'
#' @param sides An integer.
#' @param radius A number.
#'
#' @return An object of class `mesh`: a regular polygon mesh with `sides` sides and the given `radius`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshPoly(int sides, float radius);
#' ```
#'
#' @eval .family_seealso("gen_mesh_poly")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_poly(6L, 1.0)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_poly <- function(sides, radius) {
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  gen_mesh_poly_(sides, radius)
}

#' Gen Mesh Plane
#'
#' Generate plane mesh (with subdivisions).
#'
#' @param width A number.
#' @param length A number.
#' @param res_x An integer.
#' @param res_z An integer.
#'
#' @return An object of class `mesh`: a flat plane mesh with the given `width` and `length`, subdivided into `res_x` x `res_z` quads. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshPlane(float width, float length, int resX, int resZ);
#' ```
#'
#' @eval .family_seealso("gen_mesh_plane")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_plane(4.0, 4.0, 4L, 4L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_plane <- function(width, length, res_x, res_z) {
  if (!is_float(width)) abort(paste0('`width` must be a number, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_float(length)) abort(paste0('`length` must be a number, not ', friendly_typeof(length), '.'), call = NULL)
  if (!is_int(res_x)) abort(paste0('`res_x` must be an integer, not ', friendly_typeof(res_x), '.'), call = NULL)
  if (!is_int(res_z)) abort(paste0('`res_z` must be an integer, not ', friendly_typeof(res_z), '.'), call = NULL)
  gen_mesh_plane_(width, length, res_x, res_z)
}

#' Gen Mesh Cube
#'
#' Generate cuboid mesh.
#'
#' @param width A number.
#' @param height A number.
#' @param length A number.
#'
#' @return An object of class `mesh`: a cuboid mesh with the given `width`, `height`, and `length`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshCube(float width, float height, float length);
#' ```
#'
#' @eval .family_seealso("gen_mesh_cube")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_cube <- function(width, height, length) {
  if (!is_float(width)) abort(paste0('`width` must be a number, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_float(length)) abort(paste0('`length` must be a number, not ', friendly_typeof(length), '.'), call = NULL)
  gen_mesh_cube_(width, height, length)
}

#' Gen Mesh Sphere
#'
#' Generate sphere mesh (standard sphere).
#'
#' @param radius A number.
#' @param rings An integer.
#' @param slices An integer.
#'
#' @return An object of class `mesh`: a sphere mesh with the given `radius`, `rings`, and `slices`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshSphere(float radius, int rings, int slices);
#' ```
#'
#' @eval .family_seealso("gen_mesh_sphere")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 16L, 16L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_sphere <- function(radius, rings, slices) {
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_int(rings)) abort(paste0('`rings` must be an integer, not ', friendly_typeof(rings), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  gen_mesh_sphere_(radius, rings, slices)
}

#' Gen Mesh Hemi Sphere
#'
#' Generate half-sphere mesh (no bottom cap).
#'
#' @param radius A number.
#' @param rings An integer.
#' @param slices An integer.
#'
#' @return An object of class `mesh`: a hemisphere mesh (no bottom cap) with the given `radius`, `rings`, and `slices`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshHemiSphere(float radius, int rings, int slices);
#' ```
#'
#' @eval .family_seealso("gen_mesh_hemi_sphere")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_hemi_sphere(0.5, 8L, 8L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_hemi_sphere <- function(radius, rings, slices) {
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_int(rings)) abort(paste0('`rings` must be an integer, not ', friendly_typeof(rings), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  gen_mesh_hemi_sphere_(radius, rings, slices)
}

#' Gen Mesh Cylinder
#'
#' Generate cylinder mesh.
#'
#' @param radius A number.
#' @param height A number.
#' @param slices An integer.
#'
#' @return An object of class `mesh`: a cylinder mesh with the given `radius`, `height`, and number of `slices`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshCylinder(float radius, float height, int slices);
#' ```
#'
#' @eval .family_seealso("gen_mesh_cylinder")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cylinder(0.5, 2.0, 12L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_cylinder <- function(radius, height, slices) {
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  gen_mesh_cylinder_(radius, height, slices)
}

#' Gen Mesh Cone
#'
#' Generate cone/pyramid mesh.
#'
#' @param radius A number.
#' @param height A number.
#' @param slices An integer.
#'
#' @return An object of class `mesh`: a cone/pyramid mesh with the given `radius`, `height`, and number of `slices`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshCone(float radius, float height, int slices);
#' ```
#'
#' @eval .family_seealso("gen_mesh_cone")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_cone(0.5, 2.0, 12L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_cone <- function(radius, height, slices) {
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  if (!is_int(slices)) abort(paste0('`slices` must be an integer, not ', friendly_typeof(slices), '.'), call = NULL)
  gen_mesh_cone_(radius, height, slices)
}

#' Gen Mesh Torus
#'
#' Generate torus mesh.
#'
#' @param radius A number.
#' @param size A number.
#' @param rad_seg An integer.
#' @param sides An integer.
#'
#' @return An object of class `mesh`: a torus mesh with the given `radius`, tube `size`, radial segments `rad_seg`, and tube `sides`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshTorus(float radius, float size, int radSeg, int sides);
#' ```
#'
#' @eval .family_seealso("gen_mesh_torus")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_torus(0.3, 1.0, 8L, 8L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_torus <- function(radius, size, rad_seg, sides) {
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(size)) abort(paste0('`size` must be a number, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_int(rad_seg)) abort(paste0('`rad_seg` must be an integer, not ', friendly_typeof(rad_seg), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  gen_mesh_torus_(radius, size, rad_seg, sides)
}

#' Gen Mesh Knot
#'
#' Generate trefoil knot mesh.
#'
#' @param radius A number.
#' @param size A number.
#' @param rad_seg An integer.
#' @param sides An integer.
#'
#' @return An object of class `mesh`: a trefoil knot mesh with the given `radius`, tube `size`, radial segments `rad_seg`, and tube `sides`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshKnot(float radius, float size, int radSeg, int sides);
#' ```
#'
#' @eval .family_seealso("gen_mesh_knot")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_knot(0.3, 1.0, 8L, 8L)
#'   get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#' })
#'
#' @export
gen_mesh_knot <- function(radius, size, rad_seg, sides) {
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  if (!is_float(size)) abort(paste0('`size` must be a number, not ', friendly_typeof(size), '.'), call = NULL)
  if (!is_int(rad_seg)) abort(paste0('`rad_seg` must be an integer, not ', friendly_typeof(rad_seg), '.'), call = NULL)
  if (!is_int(sides)) abort(paste0('`sides` must be an integer, not ', friendly_typeof(sides), '.'), call = NULL)
  gen_mesh_knot_(radius, size, rad_seg, sides)
}

#' Gen Mesh Heightmap
#'
#' Generate heightmap mesh from image data.
#'
#' @param heightmap An image.
#' @param size A numeric vector of length 3.
#'
#' @return An object of class `mesh`: a terrain mesh built from `heightmap`, where pixel brightness determines vertex height; `size` sets the world-space dimensions. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshHeightmap(Image heightmap, Vector3 size);
#' ```
#'
#' @eval .family_seealso("gen_mesh_heightmap")
#'
#' @examplesIf has_display()
#' with_window({
#'   heightmap <- gen_image_perlin_noise(64L, 64L, 0L, 0L, 4.0)
#'   mesh <- gen_mesh_heightmap(heightmap, c(16, 4, 16))
#'   unload_image(heightmap)
#'   bb <- get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#'   bb
#' })
#'
#' @export
gen_mesh_heightmap <- function(heightmap, size) {
  if (!is_image(heightmap)) abort(paste0('`heightmap` must be an image, not ', friendly_typeof(heightmap), '.'), call = NULL)
  if (!is_vector_3(size)) abort(paste0('`size` must be a numeric vector of length 3, not ', friendly_typeof(size), '.'), call = NULL)
  gen_mesh_heightmap_(heightmap, size)
}

#' Gen Mesh Cubicmap
#'
#' Generate cubes-based map mesh from image data.
#'
#' @param cubicmap An image.
#' @param cube_size A numeric vector of length 3.
#'
#' @return An object of class `mesh`: a voxel-style mesh built from `cubicmap`, where each non-black pixel generates a cube of size `cube_size`. Free it with [unload_mesh()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Mesh GenMeshCubicmap(Image cubicmap, Vector3 cubeSize);
#' ```
#'
#' @eval .family_seealso("gen_mesh_cubicmap")
#'
#' @examplesIf has_display()
#' with_window({
#'   map <- gen_image_checked(8L, 8L, 1L, 1L, "white", "black")
#'   mesh <- gen_mesh_cubicmap(map, c(1, 1, 1))
#'   unload_image(map)
#'   bb <- get_mesh_bounding_box(mesh)
#'   unload_mesh(mesh)
#'   bb
#' })
#'
#' @export
gen_mesh_cubicmap <- function(cubicmap, cube_size) {
  if (!is_image(cubicmap)) abort(paste0('`cubicmap` must be an image, not ', friendly_typeof(cubicmap), '.'), call = NULL)
  if (!is_vector_3(cube_size)) abort(paste0('`cube_size` must be a numeric vector of length 3, not ', friendly_typeof(cube_size), '.'), call = NULL)
  gen_mesh_cubicmap_(cubicmap, cube_size)
}

#' Load Material Default
#'
#' Load default material (Supports: DIFFUSE, SPECULAR, NORMAL maps).
#'
#'
#' @return An object of class `material`: the default raylib material with diffuse, specular, and normal maps pre-loaded. Free it with [unload_material()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Material LoadMaterialDefault(void);
#' ```
#'
#' @eval .family_seealso("load_material_default")
#'
#' @examplesIf has_display()
#' with_window({
#'   mat <- load_material_default()
#'   is_material_valid(mat)
#'   unload_material(mat)
#' })
#'
#' @export
load_material_default <- function() {
  load_material_default_()
}

#' Is Material Valid
#'
#' Check if material is valid (shader assigned, map textures loaded in GPU).
#'
#' @param material A material.
#'
#' @return `TRUE` if `material` has a shader assigned and its map textures are loaded on the GPU, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMaterialValid(Material material);
#' ```
#'
#' @eval .family_seealso("is_material_valid")
#'
#' @examplesIf has_display()
#' with_window({
#'   mat <- load_material_default()
#'   is_material_valid(mat)
#'   unload_material(mat)
#' })
#'
#' @export
is_material_valid <- function(material) {
  if (!is_material(material)) abort(paste0('`material` must be a material, not ', friendly_typeof(material), '.'), call = NULL)
  is_material_valid_(material)
}

#' Unload Material
#'
#' Unload material from GPU memory (VRAM).
#'
#' @param material A material.
#'
#' @return No return value, called for the side effect of freeing the memory used by `material`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadMaterial(Material material);
#' ```
#'
#' @eval .family_seealso("unload_material")
#'
#' @examplesIf has_display()
#' with_window({
#'   mat <- load_material_default()
#'   is_material_valid(mat)
#'   unload_material(mat)
#' })
#'
#' @export
unload_material <- function(material) {
  if (!is_material(material)) abort(paste0('`material` must be a material, not ', friendly_typeof(material), '.'), call = NULL)
  unload_material_(material)
}

#' Check Collision Spheres
#'
#' Check collision between two spheres.
#'
#' @param center1 A numeric vector of length 3.
#' @param radius1 A number.
#' @param center2 A numeric vector of length 3.
#' @param radius2 A number.
#'
#' @return `TRUE` if the two spheres (defined by `center1`/`radius1` and `center2`/`radius2`) overlap, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionSpheres(Vector3 center1, float radius1, Vector3 center2, float radius2);
#' ```
#'
#' @eval .family_seealso("check_collision_spheres")
#'
#' @examples
#' check_collision_spheres(c(0, 0, 0), 50.0, c(0, 0, 0), 50.0)
#'
#' @export
check_collision_spheres <- function(center1, radius1, center2, radius2) {
  if (!is_vector_3(center1)) abort(paste0('`center1` must be a numeric vector of length 3, not ', friendly_typeof(center1), '.'), call = NULL)
  if (!is_float(radius1)) abort(paste0('`radius1` must be a number, not ', friendly_typeof(radius1), '.'), call = NULL)
  if (!is_vector_3(center2)) abort(paste0('`center2` must be a numeric vector of length 3, not ', friendly_typeof(center2), '.'), call = NULL)
  if (!is_float(radius2)) abort(paste0('`radius2` must be a number, not ', friendly_typeof(radius2), '.'), call = NULL)
  check_collision_spheres_(center1, radius1, center2, radius2)
}

#' Check Collision Boxes
#'
#' Check collision between two bounding boxes.
#'
#' @param box1 A bounding_box.
#' @param box2 A bounding_box.
#'
#' @return `TRUE` if `box1` and `box2` overlap, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionBoxes(BoundingBox box1, BoundingBox box2);
#' ```
#'
#' @eval .family_seealso("check_collision_boxes")
#'
#' @examples
#' check_collision_boxes(
#'     bounding_box(c(-1, -1, -1), c(1, 1, 1)),
#'     bounding_box(c(-1, -1, -1), c(1, 1, 1))
#'   )
#'
#' @export
check_collision_boxes <- function(box1, box2) {
  if (!is_bounding_box(box1)) abort(paste0('`box1` must be a bounding_box, not ', friendly_typeof(box1), '.'), call = NULL)
  if (!is_bounding_box(box2)) abort(paste0('`box2` must be a bounding_box, not ', friendly_typeof(box2), '.'), call = NULL)
  check_collision_boxes_(box1, box2)
}

#' Check Collision Box Sphere
#'
#' Check collision between box and sphere.
#'
#' @param box A bounding_box.
#' @param center A numeric vector of length 3.
#' @param radius A number.
#'
#' @return `TRUE` if `box` and the sphere defined by `center` and `radius` overlap, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool CheckCollisionBoxSphere(BoundingBox box, Vector3 center, float radius);
#' ```
#'
#' @eval .family_seealso("check_collision_box_sphere")
#'
#' @examples
#' check_collision_box_sphere(bounding_box(c(-1, -1, -1), c(1, 1, 1)), c(0, 0, 0), 50.0)
#'
#' @export
check_collision_box_sphere <- function(box, center, radius) {
  if (!is_bounding_box(box)) abort(paste0('`box` must be a bounding_box, not ', friendly_typeof(box), '.'), call = NULL)
  if (!is_vector_3(center)) abort(paste0('`center` must be a numeric vector of length 3, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  check_collision_box_sphere_(box, center, radius)
}

#' Get Ray Collision Sphere
#'
#' Get collision info between ray and sphere.
#'
#' @param ray A ray.
#' @param center A numeric vector of length 3.
#' @param radius A number.
#'
#' @return An object of class `ray_collision` with fields `hit`, `distance`, `point`, and `normal`: intersection data between `ray` and the sphere defined by `center` and `radius`; `hit` is `TRUE` if they intersect.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RayCollision GetRayCollisionSphere(Ray ray, Vector3 center, float radius);
#' ```
#'
#' @eval .family_seealso("get_ray_collision_sphere")
#'
#' @examples
#' get_ray_collision_sphere(ray(c(0, 0, 0), c(0, 0, 1)), c(0, 0, 0), 50.0)
#'
#' @export
get_ray_collision_sphere <- function(ray, center, radius) {
  if (!is_ray(ray)) abort(paste0('`ray` must be a ray, not ', friendly_typeof(ray), '.'), call = NULL)
  if (!is_vector_3(center)) abort(paste0('`center` must be a numeric vector of length 3, not ', friendly_typeof(center), '.'), call = NULL)
  if (!is_float(radius)) abort(paste0('`radius` must be a number, not ', friendly_typeof(radius), '.'), call = NULL)
  get_ray_collision_sphere_(ray, center, radius)
}

#' Get Ray Collision Box
#'
#' Get collision info between ray and box.
#'
#' @param ray A ray.
#' @param box A bounding_box.
#'
#' @return An object of class `ray_collision` with fields `hit`, `distance`, `point`, and `normal`: intersection data between `ray` and `box`; `hit` is `TRUE` if they intersect.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RayCollision GetRayCollisionBox(Ray ray, BoundingBox box);
#' ```
#'
#' @eval .family_seealso("get_ray_collision_box")
#'
#' @examples
#' get_ray_collision_box(ray(c(0, 0, 0), c(0, 0, 1)), bounding_box(c(-1, -1, -1), c(1, 1, 1)))
#'
#' @export
get_ray_collision_box <- function(ray, box) {
  if (!is_ray(ray)) abort(paste0('`ray` must be a ray, not ', friendly_typeof(ray), '.'), call = NULL)
  if (!is_bounding_box(box)) abort(paste0('`box` must be a bounding_box, not ', friendly_typeof(box), '.'), call = NULL)
  get_ray_collision_box_(ray, box)
}

#' Get Ray Collision Mesh
#'
#' Get collision info between ray and mesh.
#'
#' @param ray A ray.
#' @param mesh A mesh.
#' @param transform A 4x4 numeric matrix.
#'
#' @return An object of class `ray_collision` with fields `hit`, `distance`, `point`, and `normal`: intersection data between `ray` and `mesh` transformed by `transform`; `hit` is `TRUE` if they intersect.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RayCollision GetRayCollisionMesh(Ray ray, Mesh mesh, Matrix transform);
#' ```
#'
#' @eval .family_seealso("get_ray_collision_mesh")
#'
#' @examplesIf has_display()
#' with_window({
#'   mesh <- gen_mesh_sphere(0.5, 8L, 8L)
#'   r <- ray(c(0, 0, -5), c(0, 0, 1))
#'   col <- get_ray_collision_mesh(r, mesh, matrix_identity())
#'   col$hit
#'   unload_mesh(mesh)
#' })
#'
#' @export
get_ray_collision_mesh <- function(ray, mesh, transform) {
  if (!is_ray(ray)) abort(paste0('`ray` must be a ray, not ', friendly_typeof(ray), '.'), call = NULL)
  if (!is_mesh(mesh)) abort(paste0('`mesh` must be a mesh, not ', friendly_typeof(mesh), '.'), call = NULL)
  if (!is_raylib_matrix(transform)) abort(paste0('`transform` must be a 4x4 numeric matrix, not ', friendly_typeof(transform), '.'), call = NULL)
  get_ray_collision_mesh_(ray, mesh, transform)
}

#' Get Ray Collision Triangle
#'
#' Get collision info between ray and triangle.
#'
#' @param ray A ray.
#' @param p1 A numeric vector of length 3.
#' @param p2 A numeric vector of length 3.
#' @param p3 A numeric vector of length 3.
#'
#' @return An object of class `ray_collision` with fields `hit`, `distance`, `point`, and `normal`: intersection data between `ray` and the triangle defined by `p1`, `p2`, `p3`; `hit` is `TRUE` if they intersect.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RayCollision GetRayCollisionTriangle(Ray ray, Vector3 p1, Vector3 p2, Vector3 p3);
#' ```
#'
#' @eval .family_seealso("get_ray_collision_triangle")
#'
#' @examples
#' get_ray_collision_triangle(ray(c(0, 0, 0), c(0, 0, 1)), c(0, 0, 0), c(0, 0, 0), c(0, 0, 0))
#'
#' @export
get_ray_collision_triangle <- function(ray, p1, p2, p3) {
  if (!is_ray(ray)) abort(paste0('`ray` must be a ray, not ', friendly_typeof(ray), '.'), call = NULL)
  if (!is_vector_3(p1)) abort(paste0('`p1` must be a numeric vector of length 3, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_3(p2)) abort(paste0('`p2` must be a numeric vector of length 3, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_3(p3)) abort(paste0('`p3` must be a numeric vector of length 3, not ', friendly_typeof(p3), '.'), call = NULL)
  get_ray_collision_triangle_(ray, p1, p2, p3)
}

#' Get Ray Collision Quad
#'
#' Get collision info between ray and quad.
#'
#' @param ray A ray.
#' @param p1 A numeric vector of length 3.
#' @param p2 A numeric vector of length 3.
#' @param p3 A numeric vector of length 3.
#' @param p4 A numeric vector of length 3.
#'
#' @return An object of class `ray_collision` with fields `hit`, `distance`, `point`, and `normal`: intersection data between `ray` and the quad defined by `p1`, `p2`, `p3`, `p4`; `hit` is `TRUE` if they intersect.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' RayCollision GetRayCollisionQuad(Ray ray, Vector3 p1, Vector3 p2, Vector3 p3, Vector3 p4);
#' ```
#'
#' @eval .family_seealso("get_ray_collision_quad")
#'
#' @examples
#' get_ray_collision_quad(
#'     ray(c(0, 0, 0), c(0, 0, 1)),
#'     c(0, 0, 0),
#'     c(0, 0, 0),
#'     c(0, 0, 0),
#'     c(0, 0, 0)
#'   )
#'
#' @export
get_ray_collision_quad <- function(ray, p1, p2, p3, p4) {
  if (!is_ray(ray)) abort(paste0('`ray` must be a ray, not ', friendly_typeof(ray), '.'), call = NULL)
  if (!is_vector_3(p1)) abort(paste0('`p1` must be a numeric vector of length 3, not ', friendly_typeof(p1), '.'), call = NULL)
  if (!is_vector_3(p2)) abort(paste0('`p2` must be a numeric vector of length 3, not ', friendly_typeof(p2), '.'), call = NULL)
  if (!is_vector_3(p3)) abort(paste0('`p3` must be a numeric vector of length 3, not ', friendly_typeof(p3), '.'), call = NULL)
  if (!is_vector_3(p4)) abort(paste0('`p4` must be a numeric vector of length 3, not ', friendly_typeof(p4), '.'), call = NULL)
  get_ray_collision_quad_(ray, p1, p2, p3, p4)
}

#' Init Audio Device
#'
#' Initialize audio device and context.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void InitAudioDevice(void);
#' ```
#'
#' @eval .family_seealso("init_audio_device")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' is_audio_device_ready()
#' close_audio_device()
#'
#' @export
init_audio_device <- function() {
  init_audio_device_()
}

#' Close Audio Device
#'
#' Close the audio device and context.
#'
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void CloseAudioDevice(void);
#' ```
#'
#' @eval .family_seealso("close_audio_device")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' is_audio_device_ready()
#' close_audio_device()
#'
#' @export
close_audio_device <- function() {
  close_audio_device_()
}

#' Is Audio Device Ready
#'
#' Check if audio device has been initialized successfully.
#'
#'
#' @return `TRUE` if the audio device has been initialized successfully, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsAudioDeviceReady(void);
#' ```
#'
#' @eval .family_seealso("is_audio_device_ready")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' is_audio_device_ready()
#' close_audio_device()
#'
#' @export
is_audio_device_ready <- function() {
  is_audio_device_ready_()
}

#' Set Master Volume
#'
#' Set master volume (listener).
#'
#' @param volume A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMasterVolume(float volume);
#' ```
#'
#' @eval .family_seealso("set_master_volume")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' set_master_volume(0.5)
#' get_master_volume()
#' set_master_volume(1)
#' close_audio_device()
#'
#' @export
set_master_volume <- function(volume) {
  if (!is_float(volume)) abort(paste0('`volume` must be a number, not ', friendly_typeof(volume), '.'), call = NULL)
  set_master_volume_(volume)
}

#' Get Master Volume
#'
#' Get master volume (listener).
#'
#'
#' @return A single number: the current master volume level in the range 0.0 (silent) to 1.0 (full volume).
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetMasterVolume(void);
#' ```
#'
#' @eval .family_seealso("get_master_volume")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' set_master_volume(0.5)
#' get_master_volume()
#' set_master_volume(1)
#' close_audio_device()
#'
#' @export
get_master_volume <- function() {
  get_master_volume_()
}

#' Load Wave
#'
#' Load wave data from file.
#'
#' @param file_name A string.
#'
#' @return An object of class `wave`: the audio data from `file_name` loaded into CPU memory. Free it with [unload_wave()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Wave LoadWave(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_wave")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' is_wave_valid(wave)
#' unload_wave(wave)
#' close_audio_device()
#'
#' @export
load_wave <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_wave_(file_name)
}

#' Is Wave Valid
#'
#' Check if wave data is valid (data loaded and parameters).
#'
#' @param wave A wave.
#'
#' @return `TRUE` if `wave` has data loaded and valid parameters, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsWaveValid(Wave wave);
#' ```
#'
#' @eval .family_seealso("is_wave_valid")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' is_wave_valid(wave)
#' unload_wave(wave)
#' close_audio_device()
#'
#' @export
is_wave_valid <- function(wave) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  is_wave_valid_(wave)
}

#' Load Sound
#'
#' Load sound from file.
#'
#' @param file_name A string.
#'
#' @return An object of class `sound`: the audio data from `file_name` loaded into audio memory, ready to be played with [play_sound()]. Free it with [unload_sound()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Sound LoadSound(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_sound")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' is_sound_valid(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
load_sound <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_sound_(file_name)
}

#' Load Sound From Wave
#'
#' Load sound from wave data.
#'
#' @param wave A wave.
#'
#' @return An object of class `sound`: the sample data from `wave` loaded into audio memory, ready to be played with [play_sound()]. Free it with [unload_sound()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Sound LoadSoundFromWave(Wave wave);
#' ```
#'
#' @eval .family_seealso("load_sound_from_wave")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' sound <- load_sound_from_wave(wave)
#' is_sound_valid(sound)
#' unload_sound(sound)
#' unload_wave(wave)
#' close_audio_device()
#'
#' @export
load_sound_from_wave <- function(wave) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  load_sound_from_wave_(wave)
}

#' Load Sound Alias
#'
#' Load sound alias, new sound that shares the same sample data as the source sound, does not own the sound data.
#'
#' @param source A sound.
#'
#' @return An object of class `sound`: a new sound that shares the sample data of `source` without copying it; use [unload_sound_alias()] to free the alias without releasing the underlying data.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Sound LoadSoundAlias(Sound source);
#' ```
#'
#' @eval .family_seealso("load_sound_alias")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' alias <- load_sound_alias(sound)
#' is_sound_valid(alias)
#' unload_sound_alias(alias)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
load_sound_alias <- function(source) {
  if (!is_sound(source)) abort(paste0('`source` must be a sound, not ', friendly_typeof(source), '.'), call = NULL)
  load_sound_alias_(source)
}

#' Is Sound Valid
#'
#' Check if sound is valid (data loaded and buffers initialized).
#'
#' @param sound A sound.
#'
#' @return `TRUE` if `sound` has data loaded and buffers initialized, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsSoundValid(Sound sound);
#' ```
#'
#' @eval .family_seealso("is_sound_valid")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' is_sound_valid(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
is_sound_valid <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  is_sound_valid_(sound)
}

#' Unload Wave
#'
#' Unload wave data.
#'
#' @param wave A wave.
#'
#' @return No return value, called for the side effect of freeing the memory used by `wave`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadWave(Wave wave);
#' ```
#'
#' @eval .family_seealso("unload_wave")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' is_wave_valid(wave)
#' unload_wave(wave)
#' close_audio_device()
#'
#' @export
unload_wave <- function(wave) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  unload_wave_(wave)
}

#' Unload Sound
#'
#' Unload sound.
#'
#' @param sound A sound.
#'
#' @return No return value, called for the side effect of freeing the memory used by `sound`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadSound(Sound sound);
#' ```
#'
#' @eval .family_seealso("unload_sound")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' is_sound_valid(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
unload_sound <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  unload_sound_(sound)
}

#' Unload Sound Alias
#'
#' Unload sound alias (does not deallocate sample data).
#'
#' @param alias A sound.
#'
#' @return No return value, called for the side effect of freeing the memory used by `alias`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadSoundAlias(Sound alias);
#' ```
#'
#' @eval .family_seealso("unload_sound_alias")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' alias <- load_sound_alias(sound)
#' is_sound_valid(alias)
#' unload_sound_alias(alias)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
unload_sound_alias <- function(alias) {
  if (!is_sound(alias)) abort(paste0('`alias` must be a sound, not ', friendly_typeof(alias), '.'), call = NULL)
  unload_sound_alias_(alias)
}

#' Export Wave
#'
#' Export wave data to file, returns true on success.
#'
#' @param wave A wave.
#' @param file_name A string.
#'
#' @return `TRUE` if `wave` data was written successfully to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportWave(Wave wave, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_wave")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' tmp <- tempfile(fileext = ".wav")
#' export_wave(wave, tmp)
#' file.exists(tmp)
#' unlink(tmp)
#' unload_wave(wave)
#' close_audio_device()
#'
#' @export
export_wave <- function(wave, file_name) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_wave_(wave, file_name)
}

#' Export Wave As Code
#'
#' Export wave sample data to code (.h), returns true on success.
#'
#' @param wave A wave.
#' @param file_name A string.
#'
#' @return `TRUE` if `wave` sample data was exported successfully as a C code header file to `file_name`, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool ExportWaveAsCode(Wave wave, const char * fileName);
#' ```
#'
#' @eval .family_seealso("export_wave_as_code")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' tmp <- tempfile(fileext = ".h")
#' export_wave_as_code(wave, tmp)
#' file.exists(tmp)
#' unlink(tmp)
#' unload_wave(wave)
#' close_audio_device()
#'
#' @export
export_wave_as_code <- function(wave, file_name) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  export_wave_as_code_(wave, file_name)
}

#' Play Sound
#'
#' Play a sound.
#'
#' @param sound A sound.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PlaySound(Sound sound);
#' ```
#'
#' @eval .family_seealso("play_sound")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' play_sound(sound)
#' is_sound_playing(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
play_sound <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  play_sound_(sound)
}

#' Stop Sound
#'
#' Stop playing a sound.
#'
#' @param sound A sound.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void StopSound(Sound sound);
#' ```
#'
#' @eval .family_seealso("stop_sound")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' play_sound(sound)
#' is_sound_playing(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
stop_sound <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  stop_sound_(sound)
}

#' Pause Sound
#'
#' Pause a sound.
#'
#' @param sound A sound.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PauseSound(Sound sound);
#' ```
#'
#' @eval .family_seealso("pause_sound")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' play_sound(sound)
#' pause_sound(sound)
#' resume_sound(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
pause_sound <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  pause_sound_(sound)
}

#' Resume Sound
#'
#' Resume a paused sound.
#'
#' @param sound A sound.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ResumeSound(Sound sound);
#' ```
#'
#' @eval .family_seealso("resume_sound")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' play_sound(sound)
#' pause_sound(sound)
#' resume_sound(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
resume_sound <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  resume_sound_(sound)
}

#' Is Sound Playing
#'
#' Check if sound is currently playing.
#'
#' @param sound A sound.
#'
#' @return `TRUE` if `sound` is currently playing, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsSoundPlaying(Sound sound);
#' ```
#'
#' @eval .family_seealso("is_sound_playing")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' play_sound(sound)
#' is_sound_playing(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
is_sound_playing <- function(sound) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  is_sound_playing_(sound)
}

#' Set Sound Volume
#'
#' Set volume for a sound (1.0 is max level).
#'
#' @param sound A sound.
#' @param volume A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetSoundVolume(Sound sound, float volume);
#' ```
#'
#' @eval .family_seealso("set_sound_volume")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' set_sound_volume(sound, 0.5)
#' set_sound_pitch(sound, 1.2)
#' set_sound_pan(sound, 0.5)
#' play_sound(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
set_sound_volume <- function(sound, volume) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  if (!is_float(volume)) abort(paste0('`volume` must be a number, not ', friendly_typeof(volume), '.'), call = NULL)
  set_sound_volume_(sound, volume)
}

#' Set Sound Pitch
#'
#' Set pitch for a sound (1.0 is base level).
#'
#' @param sound A sound.
#' @param pitch A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetSoundPitch(Sound sound, float pitch);
#' ```
#'
#' @eval .family_seealso("set_sound_pitch")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' set_sound_volume(sound, 0.5)
#' set_sound_pitch(sound, 1.2)
#' set_sound_pan(sound, 0.5)
#' play_sound(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
set_sound_pitch <- function(sound, pitch) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  if (!is_float(pitch)) abort(paste0('`pitch` must be a number, not ', friendly_typeof(pitch), '.'), call = NULL)
  set_sound_pitch_(sound, pitch)
}

#' Set Sound Pan
#'
#' Set pan for a sound (-1.0 left, 0.0 center, 1.0 right).
#'
#' @param sound A sound.
#' @param pan A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetSoundPan(Sound sound, float pan);
#' ```
#'
#' @eval .family_seealso("set_sound_pan")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' sound <- load_sound(beep)
#' set_sound_volume(sound, 0.5)
#' set_sound_pitch(sound, 1.2)
#' set_sound_pan(sound, 0.5)
#' play_sound(sound)
#' stop_sound(sound)
#' unload_sound(sound)
#' close_audio_device()
#'
#' @export
set_sound_pan <- function(sound, pan) {
  if (!is_sound(sound)) abort(paste0('`sound` must be a sound, not ', friendly_typeof(sound), '.'), call = NULL)
  if (!is_float(pan)) abort(paste0('`pan` must be a number, not ', friendly_typeof(pan), '.'), call = NULL)
  set_sound_pan_(sound, pan)
}

#' Wave Copy
#'
#' Copy a wave to a new wave.
#'
#' @param wave A wave.
#'
#' @return An object of class `wave`: an independent copy of `wave` stored in CPU memory. Free it with [unload_wave()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Wave WaveCopy(Wave wave);
#' ```
#'
#' @eval .family_seealso("wave_copy")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' wave <- load_wave(beep)
#' wave2 <- wave_copy(wave)
#' is_wave_valid(wave2)
#' unload_wave(wave)
#' unload_wave(wave2)
#' close_audio_device()
#'
#' @export
wave_copy <- function(wave) {
  if (!is_wave(wave)) abort(paste0('`wave` must be a wave, not ', friendly_typeof(wave), '.'), call = NULL)
  wave_copy_(wave)
}

#' Load Music Stream
#'
#' Load music stream from file.
#'
#' @param file_name A string.
#'
#' @return An object of class `music`: the music stream opened from `file_name`, ready to be played with [play_music_stream()]. Free it with [unload_music_stream()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' Music LoadMusicStream(const char * fileName);
#' ```
#'
#' @eval .family_seealso("load_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' is_music_valid(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
load_music_stream <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  load_music_stream_(file_name)
}

#' Is Music Valid
#'
#' Check if music stream is valid (context and buffers initialized).
#'
#' @param music A music.
#'
#' @return `TRUE` if `music` has an initialized context and buffers, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMusicValid(Music music);
#' ```
#'
#' @eval .family_seealso("is_music_valid")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' is_music_valid(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
is_music_valid <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  is_music_valid_(music)
}

#' Unload Music Stream
#'
#' Unload music stream.
#'
#' @param music A music.
#'
#' @return No return value, called for the side effect of freeing the memory used by `music`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadMusicStream(Music music);
#' ```
#'
#' @eval .family_seealso("unload_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' is_music_valid(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
unload_music_stream <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  unload_music_stream_(music)
}

#' Play Music Stream
#'
#' Start music playing.
#'
#' @param music A music.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PlayMusicStream(Music music);
#' ```
#'
#' @eval .family_seealso("play_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' is_music_stream_playing(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
play_music_stream <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  play_music_stream_(music)
}

#' Is Music Stream Playing
#'
#' Check if music is playing.
#'
#' @param music A music.
#'
#' @return `TRUE` if `music` is currently playing, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsMusicStreamPlaying(Music music);
#' ```
#'
#' @eval .family_seealso("is_music_stream_playing")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' is_music_stream_playing(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
is_music_stream_playing <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  is_music_stream_playing_(music)
}

#' Update Music Stream
#'
#' Update buffers for music streaming.
#'
#' @param music A music.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UpdateMusicStream(Music music);
#' ```
#'
#' @eval .family_seealso("update_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' is_music_stream_playing(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
update_music_stream <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  update_music_stream_(music)
}

#' Stop Music Stream
#'
#' Stop music playing.
#'
#' @param music A music.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void StopMusicStream(Music music);
#' ```
#'
#' @eval .family_seealso("stop_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' is_music_stream_playing(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
stop_music_stream <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  stop_music_stream_(music)
}

#' Pause Music Stream
#'
#' Pause music playing.
#'
#' @param music A music.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PauseMusicStream(Music music);
#' ```
#'
#' @eval .family_seealso("pause_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' pause_music_stream(music)
#' is_music_stream_playing(music)
#' resume_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
pause_music_stream <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  pause_music_stream_(music)
}

#' Resume Music Stream
#'
#' Resume playing paused music.
#'
#' @param music A music.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ResumeMusicStream(Music music);
#' ```
#'
#' @eval .family_seealso("resume_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' pause_music_stream(music)
#' is_music_stream_playing(music)
#' resume_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
resume_music_stream <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  resume_music_stream_(music)
}

#' Seek Music Stream
#'
#' Seek music to a position (in seconds).
#'
#' @param music A music.
#' @param position A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SeekMusicStream(Music music, float position);
#' ```
#'
#' @eval .family_seealso("seek_music_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' seek_music_stream(music, 0)
#' get_music_time_played(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
seek_music_stream <- function(music, position) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  if (!is_float(position)) abort(paste0('`position` must be a number, not ', friendly_typeof(position), '.'), call = NULL)
  seek_music_stream_(music, position)
}

#' Set Music Volume
#'
#' Set volume for music (1.0 is max level).
#'
#' @param music A music.
#' @param volume A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMusicVolume(Music music, float volume);
#' ```
#'
#' @eval .family_seealso("set_music_volume")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' set_music_volume(music, 0.5)
#' set_music_pitch(music, 1.0)
#' set_music_pan(music, 0.5)
#' play_music_stream(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
set_music_volume <- function(music, volume) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  if (!is_float(volume)) abort(paste0('`volume` must be a number, not ', friendly_typeof(volume), '.'), call = NULL)
  set_music_volume_(music, volume)
}

#' Set Music Pitch
#'
#' Set pitch for music (1.0 is base level).
#'
#' @param music A music.
#' @param pitch A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMusicPitch(Music music, float pitch);
#' ```
#'
#' @eval .family_seealso("set_music_pitch")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' set_music_volume(music, 0.5)
#' set_music_pitch(music, 1.0)
#' set_music_pan(music, 0.5)
#' play_music_stream(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
set_music_pitch <- function(music, pitch) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  if (!is_float(pitch)) abort(paste0('`pitch` must be a number, not ', friendly_typeof(pitch), '.'), call = NULL)
  set_music_pitch_(music, pitch)
}

#' Set Music Pan
#'
#' Set pan for music (-1.0 left, 0.0 center, 1.0 right).
#'
#' @param music A music.
#' @param pan A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetMusicPan(Music music, float pan);
#' ```
#'
#' @eval .family_seealso("set_music_pan")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' set_music_volume(music, 0.5)
#' set_music_pitch(music, 1.0)
#' set_music_pan(music, 0.5)
#' play_music_stream(music)
#' for (i in seq_len(3)) update_music_stream(music)
#' stop_music_stream(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
set_music_pan <- function(music, pan) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  if (!is_float(pan)) abort(paste0('`pan` must be a number, not ', friendly_typeof(pan), '.'), call = NULL)
  set_music_pan_(music, pan)
}

#' Get Music Time Length
#'
#' Get music time length (in seconds).
#'
#' @param music A music.
#'
#' @return A single number: the total duration of `music` in seconds.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetMusicTimeLength(Music music);
#' ```
#'
#' @eval .family_seealso("get_music_time_length")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' get_music_time_length(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
get_music_time_length <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  get_music_time_length_(music)
}

#' Get Music Time Played
#'
#' Get current music time played (in seconds).
#'
#' @param music A music.
#'
#' @return A single number: the number of seconds of `music` that have been played so far.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' float GetMusicTimePlayed(Music music);
#' ```
#'
#' @eval .family_seealso("get_music_time_played")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' beep <- system.file("extdata", "beep.wav", package = "raylibr")
#' music <- load_music_stream(beep)
#' play_music_stream(music)
#' seek_music_stream(music, 0)
#' get_music_time_played(music)
#' unload_music_stream(music)
#' close_audio_device()
#'
#' @export
get_music_time_played <- function(music) {
  if (!is_music(music)) abort(paste0('`music` must be a music, not ', friendly_typeof(music), '.'), call = NULL)
  get_music_time_played_(music)
}

#' Load Audio Stream
#'
#' Load audio stream (to stream raw audio pcm data).
#'
#' @param sample_rate A non-negative integer.
#' @param sample_size A non-negative integer.
#' @param channels A non-negative integer.
#'
#' @return An object of class `audio_stream`: an empty audio stream configured for `sample_rate` Hz, `sample_size`-bit samples, and `channels` channels, ready to receive raw PCM data. Free it with [unload_audio_stream()] when no longer needed.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' AudioStream LoadAudioStream(unsigned int sampleRate, unsigned int sampleSize, unsigned int channels);
#' ```
#'
#' @eval .family_seealso("load_audio_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' is_audio_stream_valid(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
load_audio_stream <- function(sample_rate, sample_size, channels) {
  if (!is_unsigned_int(sample_rate)) abort(paste0('`sample_rate` must be a non-negative integer, not ', friendly_typeof(sample_rate), '.'), call = NULL)
  if (!is_unsigned_int(sample_size)) abort(paste0('`sample_size` must be a non-negative integer, not ', friendly_typeof(sample_size), '.'), call = NULL)
  if (!is_unsigned_int(channels)) abort(paste0('`channels` must be a non-negative integer, not ', friendly_typeof(channels), '.'), call = NULL)
  load_audio_stream_(sample_rate, sample_size, channels)
}

#' Is Audio Stream Valid
#'
#' Check if an audio stream is valid (buffers initialized).
#'
#' @param stream An audio_stream.
#'
#' @return `TRUE` if `stream` is valid (buffers initialized), otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsAudioStreamValid(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("is_audio_stream_valid")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' is_audio_stream_valid(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
is_audio_stream_valid <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  is_audio_stream_valid_(stream)
}

#' Unload Audio Stream
#'
#' Unload audio stream and free memory.
#'
#' @param stream An audio_stream.
#'
#' @return No return value, called for the side effect of freeing the memory used by `stream`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void UnloadAudioStream(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("unload_audio_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' is_audio_stream_valid(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
unload_audio_stream <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  unload_audio_stream_(stream)
}

#' Is Audio Stream Processed
#'
#' Check if any audio stream buffers requires refill.
#'
#' @param stream An audio_stream.
#'
#' @return `TRUE` if one or more audio stream buffers need to be refilled, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsAudioStreamProcessed(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("is_audio_stream_processed")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' play_audio_stream(stream)
#' is_audio_stream_playing(stream)
#' is_audio_stream_processed(stream)
#' stop_audio_stream(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
is_audio_stream_processed <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  is_audio_stream_processed_(stream)
}

#' Play Audio Stream
#'
#' Play audio stream.
#'
#' @param stream An audio_stream.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PlayAudioStream(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("play_audio_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' play_audio_stream(stream)
#' is_audio_stream_playing(stream)
#' is_audio_stream_processed(stream)
#' stop_audio_stream(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
play_audio_stream <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  play_audio_stream_(stream)
}

#' Pause Audio Stream
#'
#' Pause audio stream.
#'
#' @param stream An audio_stream.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void PauseAudioStream(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("pause_audio_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' play_audio_stream(stream)
#' pause_audio_stream(stream)
#' is_audio_stream_playing(stream)
#' resume_audio_stream(stream)
#' stop_audio_stream(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
pause_audio_stream <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  pause_audio_stream_(stream)
}

#' Resume Audio Stream
#'
#' Resume audio stream.
#'
#' @param stream An audio_stream.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void ResumeAudioStream(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("resume_audio_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' play_audio_stream(stream)
#' pause_audio_stream(stream)
#' is_audio_stream_playing(stream)
#' resume_audio_stream(stream)
#' stop_audio_stream(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
resume_audio_stream <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  resume_audio_stream_(stream)
}

#' Is Audio Stream Playing
#'
#' Check if audio stream is playing.
#'
#' @param stream An audio_stream.
#'
#' @return `TRUE` if `stream` is currently playing, otherwise `FALSE`.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' bool IsAudioStreamPlaying(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("is_audio_stream_playing")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' play_audio_stream(stream)
#' is_audio_stream_playing(stream)
#' is_audio_stream_processed(stream)
#' stop_audio_stream(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
is_audio_stream_playing <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  is_audio_stream_playing_(stream)
}

#' Stop Audio Stream
#'
#' Stop audio stream.
#'
#' @param stream An audio_stream.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void StopAudioStream(AudioStream stream);
#' ```
#'
#' @eval .family_seealso("stop_audio_stream")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' play_audio_stream(stream)
#' is_audio_stream_playing(stream)
#' is_audio_stream_processed(stream)
#' stop_audio_stream(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
stop_audio_stream <- function(stream) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  stop_audio_stream_(stream)
}

#' Set Audio Stream Volume
#'
#' Set volume for audio stream (1.0 is max level).
#'
#' @param stream An audio_stream.
#' @param volume A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetAudioStreamVolume(AudioStream stream, float volume);
#' ```
#'
#' @eval .family_seealso("set_audio_stream_volume")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' set_audio_stream_volume(stream, 0.5)
#' set_audio_stream_pitch(stream, 1.0)
#' set_audio_stream_pan(stream, 0.5)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
set_audio_stream_volume <- function(stream, volume) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  if (!is_float(volume)) abort(paste0('`volume` must be a number, not ', friendly_typeof(volume), '.'), call = NULL)
  set_audio_stream_volume_(stream, volume)
}

#' Set Audio Stream Pitch
#'
#' Set pitch for audio stream (1.0 is base level).
#'
#' @param stream An audio_stream.
#' @param pitch A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetAudioStreamPitch(AudioStream stream, float pitch);
#' ```
#'
#' @eval .family_seealso("set_audio_stream_pitch")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' set_audio_stream_volume(stream, 0.5)
#' set_audio_stream_pitch(stream, 1.0)
#' set_audio_stream_pan(stream, 0.5)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
set_audio_stream_pitch <- function(stream, pitch) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  if (!is_float(pitch)) abort(paste0('`pitch` must be a number, not ', friendly_typeof(pitch), '.'), call = NULL)
  set_audio_stream_pitch_(stream, pitch)
}

#' Set Audio Stream Pan
#'
#' Set pan for audio stream (-1.0 left, 0.0 center, 1.0 right).
#'
#' @param stream An audio_stream.
#' @param pan A number.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetAudioStreamPan(AudioStream stream, float pan);
#' ```
#'
#' @eval .family_seealso("set_audio_stream_pan")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' set_audio_stream_volume(stream, 0.5)
#' set_audio_stream_pitch(stream, 1.0)
#' set_audio_stream_pan(stream, 0.5)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
set_audio_stream_pan <- function(stream, pan) {
  if (!is_audio_stream(stream)) abort(paste0('`stream` must be an audio_stream, not ', friendly_typeof(stream), '.'), call = NULL)
  if (!is_float(pan)) abort(paste0('`pan` must be a number, not ', friendly_typeof(pan), '.'), call = NULL)
  set_audio_stream_pan_(stream, pan)
}

#' Set Audio Stream Buffer Size Default
#'
#' Default size for new audio streams.
#'
#' @param size An integer.
#'
#' @return No return value, called for side effects.
#'
#' @note This function has been auto-generated from the following Raylib function definition:
#'
#' ```
#' void SetAudioStreamBufferSizeDefault(int size);
#' ```
#'
#' @eval .family_seealso("set_audio_stream_buffer_size_default")
#'
#' @examplesIf has_display()
#' init_audio_device()
#' set_audio_stream_buffer_size_default(4096L)
#' stream <- load_audio_stream(22050L, 16L, 1L)
#' is_audio_stream_valid(stream)
#' unload_audio_stream(stream)
#' close_audio_device()
#'
#' @export
set_audio_stream_buffer_size_default <- function(size) {
  if (!is_int(size)) abort(paste0('`size` must be an integer, not ', friendly_typeof(size), '.'), call = NULL)
  set_audio_stream_buffer_size_default_(size)
}

