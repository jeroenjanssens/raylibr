# Do not edit by hand.

#' Gui Enable
#'
#' Enable gui controls (global state).
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_enable")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_disable()
#'   gui_button(rectangle(50, 50, 200, 40), "Disabled button")
#'   gui_enable()
#'   gui_button(rectangle(50, 120, 200, 40), "Enabled button")
#' })
#'
#' @export
gui_enable <- function() {
  gui_enable_()
}

#' Gui Disable
#'
#' Disable gui controls (global state).
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_disable")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_disable()
#'   gui_button(rectangle(50, 50, 200, 40), "Disabled button")
#'   gui_enable()
#'   gui_button(rectangle(50, 120, 200, 40), "Enabled button")
#' })
#'
#' @export
gui_disable <- function() {
  gui_disable_()
}

#' Gui Lock
#'
#' Lock gui controls (global state).
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_lock")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_lock()
#'   gui_button(rectangle(50, 50, 200, 40), "Locked (disabled)")
#'   gui_unlock()
#' })
#'
#' @export
gui_lock <- function() {
  gui_lock_()
}

#' Gui Unlock
#'
#' Unlock gui controls (global state).
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_unlock")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_lock()
#'   gui_button(rectangle(50, 50, 200, 40), "Locked (disabled)")
#'   gui_unlock()
#' })
#'
#' @export
gui_unlock <- function() {
  gui_unlock_()
}

#' Gui Is Locked
#'
#' Check if gui is locked (global state).
#'
#' @return `TRUE` if the raygui state is locked (inputs are ignored across all controls), otherwise `FALSE`.
#'
#' @eval .family_seealso("gui_is_locked")
#'
#' @examples
#' gui_is_locked()
#'
#' @export
gui_is_locked <- function() {
  gui_is_locked_()
}

#' Gui Set Alpha
#'
#' Set gui controls alpha (global state), alpha goes from 0.0f to 1.0f.
#'
#' @param alpha A number.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_set_alpha")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_set_alpha(0.4)
#'   gui_button(rectangle(50, 50, 200, 40), "Faded out")
#'   gui_set_alpha(1)
#'   gui_button(rectangle(50, 120, 200, 40), "Full opacity")
#' })
#'
#' @export
gui_set_alpha <- function(alpha) {
  if (!is_float(alpha)) abort(paste0('`alpha` must be a number, not ', friendly_typeof(alpha), '.'), call = NULL)
  gui_set_alpha_(alpha)
}

#' Gui Set State
#'
#' Set gui state (global state).
#'
#' @param state An integer.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_set_state")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_set_state(gui_state$disabled)
#'   gui_button(rectangle(50, 50, 200, 40), "Disabled state")
#'   gui_set_state(gui_state$normal)
#'   gui_button(rectangle(50, 120, 200, 40), "Normal state")
#' })
#'
#' @export
gui_set_state <- function(state) {
  if (!is_int(state)) abort(paste0('`state` must be an integer, not ', friendly_typeof(state), '.'), call = NULL)
  gui_set_state_(state)
}

#' Gui Get State
#'
#' Get gui state (global state).
#'
#' @return A single integer: the current raygui interaction state (0 = normal, 1 = focused, 2 = pressed, 3 = disabled).
#'
#' @eval .family_seealso("gui_get_state")
#'
#' @examples
#' gui_get_state()
#'
#' @export
gui_get_state <- function() {
  gui_get_state_()
}

#' Gui Set Font
#'
#' Set gui custom font (global state).
#'
#' @param font A font.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_set_font")
#'
#' @examplesIf has_display()
#' with_window({
#'   font <- get_font_default()
#'   gui_set_font(font)
#'   img <- raylibr_screenshot(function() {
#'     gui_label(rectangle(50, 50, 400, 40), "Text rendered with custom font")
#'     gui_button(rectangle(50, 120, 200, 40), "Button")
#'   })
#'   gui_set_font(get_font_default())
#'   img
#' })
#'
#' @export
gui_set_font <- function(font) {
  if (!is_font(font)) abort(paste0('`font` must be a font, not ', friendly_typeof(font), '.'), call = NULL)
  gui_set_font_(font)
}

#' Gui Get Font
#'
#' Get gui custom font (global state).
#'
#' @return An object of class `font`: the current raygui custom font (the raylib default font if none has been set with [gui_set_font()]).
#'
#' @eval .family_seealso("gui_get_font")
#'
#' @examples
#' gui_get_font()
#'
#' @export
gui_get_font <- function() {
  gui_get_font_()
}

#' Gui Set Style
#'
#' Set one style property.
#'
#' @param control An integer.
#' @param property An integer.
#' @param value An integer.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_set_style")
#'
#' @examples
#' gui_set_style(0L, 0L, 0L)
#'
#' @export
gui_set_style <- function(control, property, value) {
  if (!is_int(control)) abort(paste0('`control` must be an integer, not ', friendly_typeof(control), '.'), call = NULL)
  if (!is_int(property)) abort(paste0('`property` must be an integer, not ', friendly_typeof(property), '.'), call = NULL)
  if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
  gui_set_style_(control, property, value)
}

#' Gui Get Style
#'
#' Get one style property.
#'
#' @param control An integer.
#' @param property An integer.
#'
#' @return A single integer: the value of the requested style property for `control`.
#'
#' @eval .family_seealso("gui_get_style")
#'
#' @examples
#' gui_get_style(0L, 0L)
#'
#' @export
gui_get_style <- function(control, property) {
  if (!is_int(control)) abort(paste0('`control` must be an integer, not ', friendly_typeof(control), '.'), call = NULL)
  if (!is_int(property)) abort(paste0('`property` must be an integer, not ', friendly_typeof(property), '.'), call = NULL)
  gui_get_style_(control, property)
}

#' Gui Load Style
#'
#' Load style file over global style variable (.rgs).
#'
#' @param file_name A string.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_load_style")
#'
#' @examplesIf has_display()
#' rgs <- tempfile(fileext = ".rgs")
#' writeLines(c(
#'   "# raygui style",
#'   "p 0 1 0x2f7486ff",
#'   "p 0 2 0xffffffff"
#' ), rgs)
#' gui_load_style(rgs)
#' unlink(rgs)
#' img <- raylibr_screenshot(function() {
#'   gui_button(rectangle(50, 50, 200, 40), "Styled button")
#'   gui_label(rectangle(50, 120, 300, 30), "Custom style applied")
#' })
#' gui_load_style_default()
#' img
#'
#' @export
gui_load_style <- function(file_name) {
  if (!is_const_char_pointer(file_name)) abort(paste0('`file_name` must be a string, not ', friendly_typeof(file_name), '.'), call = NULL)
  gui_load_style_(file_name)
}

#' Gui Load Style Default
#'
#' Load style default over global style.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_load_style_default")
#'
#' @examplesIf has_display()
#' rgs <- tempfile(fileext = ".rgs")
#' writeLines(c(
#'   "# raygui style",
#'   "p 0 1 0x2f7486ff",
#'   "p 0 2 0xffffffff"
#' ), rgs)
#' gui_load_style(rgs)
#' unlink(rgs)
#' img <- raylibr_screenshot(function() {
#'   gui_button(rectangle(50, 50, 200, 40), "Styled button")
#'   gui_label(rectangle(50, 120, 300, 30), "Custom style applied")
#' })
#' gui_load_style_default()
#' img
#'
#' @export
gui_load_style_default <- function() {
  gui_load_style_default_()
}

#' Gui Enable Tooltip
#'
#' Enable gui tooltips (global state).
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_enable_tooltip")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_enable_tooltip()
#'   gui_set_tooltip("Hover tooltip text")
#'   gui_button(rectangle(50, 50, 200, 40), "Hover me")
#'   gui_disable_tooltip()
#' })
#'
#' @export
gui_enable_tooltip <- function() {
  gui_enable_tooltip_()
}

#' Gui Disable Tooltip
#'
#' Disable gui tooltips (global state).
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_disable_tooltip")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_enable_tooltip()
#'   gui_set_tooltip("Hover tooltip text")
#'   gui_button(rectangle(50, 50, 200, 40), "Hover me")
#'   gui_disable_tooltip()
#' })
#'
#' @export
gui_disable_tooltip <- function() {
  gui_disable_tooltip_()
}

#' Gui Set Tooltip
#'
#' Set tooltip string.
#'
#' @param tooltip A string.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_set_tooltip")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_enable_tooltip()
#'   gui_set_tooltip("This button does something useful")
#'   gui_button(rectangle(50, 50, 200, 40), "Hover for tip")
#'   gui_disable_tooltip()
#' })
#'
#' @export
gui_set_tooltip <- function(tooltip) {
  if (!is_const_char_pointer(tooltip)) abort(paste0('`tooltip` must be a string, not ', friendly_typeof(tooltip), '.'), call = NULL)
  gui_set_tooltip_(tooltip)
}

#' Gui Set Icon Scale
#'
#' Set default icon drawing size.
#'
#' @param scale An integer.
#'
#' @return No return value, called for side effects.
#'
#' @eval .family_seealso("gui_set_icon_scale")
#'
#' @examples
#' gui_set_icon_scale(0L)
#'
#' @export
gui_set_icon_scale <- function(scale) {
  if (!is_int(scale)) abort(paste0('`scale` must be an integer, not ', friendly_typeof(scale), '.'), call = NULL)
  gui_set_icon_scale_(scale)
}

#' Gui Draw Icon
#'
#' Draw icon using pixel size at specified position.
#'
#' @param icon_id An integer.
#' @param pos_x An integer.
#' @param pos_y An integer.
#' @param pixel_size An integer.
#' @param color A color.
#'
#' @return No return value, called for the side effect of drawing.
#'
#' @eval .family_seealso("gui_draw_icon")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_draw_icon(gui_icon$heart, 50L, 50L, 4L, "red")
#'   gui_draw_icon(gui_icon$star, 150L, 50L, 4L, "yellow")
#'   gui_draw_icon(gui_icon$gear, 250L, 50L, 4L, "white")
#' })
#'
#' @export
gui_draw_icon <- function(icon_id, pos_x, pos_y, pixel_size, color) {
  if (!is_int(icon_id)) abort(paste0('`icon_id` must be an integer, not ', friendly_typeof(icon_id), '.'), call = NULL)
  if (!is_int(pos_x)) abort(paste0('`pos_x` must be an integer, not ', friendly_typeof(pos_x), '.'), call = NULL)
  if (!is_int(pos_y)) abort(paste0('`pos_y` must be an integer, not ', friendly_typeof(pos_y), '.'), call = NULL)
  if (!is_int(pixel_size)) abort(paste0('`pixel_size` must be an integer, not ', friendly_typeof(pixel_size), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  gui_draw_icon_(icon_id, pos_x, pos_y, pixel_size, color)
}

#' Gui Get Text Width
#'
#' Get text width considering gui style and icon size (if required).
#'
#' @param text A string.
#'
#' @return A single integer: the width of `text` in pixels, as rendered with the current raygui font and size.
#'
#' @eval .family_seealso("gui_get_text_width")
#'
#' @examplesIf has_display()
#' with_window({
#'   gui_get_text_width("Hello World")
#' })
#'
#' @export
gui_get_text_width <- function(text) {
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_get_text_width_(text)
}

#' Gui Window Box
#'
#' Window Box control, shows a window that can be closed.
#'
#' @param bounds A rectangle.
#' @param title A string.
#'
#' @return A single integer: 1 if the close button was clicked in this frame, 0 otherwise.
#'
#' @eval .family_seealso("gui_window_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_window_box(rectangle(50, 20, 500, 400), "My Window")
#' })
#' state$res  # 1 when the close button is clicked
#' img
#'
#' @export
gui_window_box <- function(bounds, title) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(title)) abort(paste0('`title` must be a string, not ', friendly_typeof(title), '.'), call = NULL)
  gui_window_box_(bounds, title)
}

#' Gui Group Box
#'
#' Group Box control with text name.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer, always 0 (the control is decorative and has no interaction).
#'
#' @eval .family_seealso("gui_group_box")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_group_box(rectangle(20, 20, 300, 150), "Settings")
#'   gui_label(rectangle(40, 60, 200, 25), "Some option")
#' })
#'
#' @export
gui_group_box <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_group_box_(bounds, text)
}

#' Gui Line
#'
#' Line separator control, could contain text.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer, always 0 (the control is decorative and has no interaction).
#'
#' @eval .family_seealso("gui_line")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_label(rectangle(50, 50, 200, 25), "Above the line")
#'   gui_line(rectangle(20, 90, 400, 10), "")
#'   gui_label(rectangle(50, 110, 200, 25), "Below the line")
#' })
#'
#' @export
gui_line <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_line_(bounds, text)
}

#' Gui Panel
#'
#' Panel control, useful to group controls.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer, always 0 (the control is decorative and has no interaction).
#'
#' @eval .family_seealso("gui_panel")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_panel(rectangle(20, 20, 300, 200), "My Panel")
#'   gui_label(rectangle(40, 60, 200, 25), "Panel content")
#' })
#'
#' @export
gui_panel <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_panel_(bounds, text)
}

#' Gui Label
#'
#' Label control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer, always 0 (the control is display-only and has no interaction).
#'
#' @eval .family_seealso("gui_label")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_label(rectangle(50, 50, 300, 30), "Hello from raygui!")
#' })
#'
#' @export
gui_label <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_label_(bounds, text)
}

#' Gui Button
#'
#' Button control, returns true when clicked.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer: 1 if the button was clicked in this frame, 0 otherwise.
#'
#' @eval .family_seealso("gui_button")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_button(rectangle(50, 50, 200, 40), "Click Me")
#' })
#' state$res  # 0 normally; 1 when clicked
#' img
#'
#' @export
gui_button <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_button_(bounds, text)
}

#' Gui Label Button
#'
#' Label button control, returns true when clicked.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer: 1 if the label button was clicked in this frame, 0 otherwise.
#'
#' @eval .family_seealso("gui_label_button")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_label_button(rectangle(50, 50, 200, 30), "Click this link")
#' })
#' state$res
#' img
#'
#' @export
gui_label_button <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_label_button_(bounds, text)
}

#' Gui Toggle
#'
#' Toggle Button control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param active A logical (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the toggle state changed and 0 otherwise, and `active`, a logical with the new toggle state.
#'
#' @eval .family_seealso("gui_toggle")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_toggle(rectangle(50, 50, 120, 35), "Active", TRUE)
#' })
#' state$res$active  # current toggle state
#' img
#'
#' @export
gui_toggle <- function(bounds, text, active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_bool(active)) abort(paste0('`active` must be a logical, not ', friendly_typeof(active), '.'), call = NULL)
  gui_toggle_(bounds, text, active)
}

#' Gui Toggle Group
#'
#' Toggle Group control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param active An integer (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the selection changed and 0 otherwise, and `active`, the 0-based index of the active toggle (a single integer).
#'
#' @eval .family_seealso("gui_toggle_group")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_toggle_group(rectangle(50, 50, 100, 35), "One;Two;Three", 0L)
#' })
#' state$res$active  # index of selected item
#' img
#'
#' @export
gui_toggle_group <- function(bounds, text, active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(active)) abort(paste0('`active` must be an integer, not ', friendly_typeof(active), '.'), call = NULL)
  gui_toggle_group_(bounds, text, active)
}

#' Gui Toggle Slider
#'
#' Toggle Slider control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param active An integer (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the active option changed and 0 otherwise, and `active`, the 0-based index of the active option (a single integer).
#'
#' @eval .family_seealso("gui_toggle_slider")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_toggle_slider(rectangle(50, 50, 300, 35), "Low;Mid;High", 1L)
#' })
#' state$res$active  # index of active segment
#' img
#'
#' @export
gui_toggle_slider <- function(bounds, text, active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(active)) abort(paste0('`active` must be an integer, not ', friendly_typeof(active), '.'), call = NULL)
  gui_toggle_slider_(bounds, text, active)
}

#' Gui Check Box
#'
#' Check Box control, returns true when active.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param checked A logical (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the checkbox state changed and 0 otherwise, and `checked`, a logical with the new checked state.
#'
#' @eval .family_seealso("gui_check_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_check_box(rectangle(50, 50, 20, 20), "Enable feature", TRUE)
#' })
#' state$res$checked  # current checked state
#' img
#'
#' @export
gui_check_box <- function(bounds, text, checked) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_bool(checked)) abort(paste0('`checked` must be a logical, not ', friendly_typeof(checked), '.'), call = NULL)
  gui_check_box_(bounds, text, checked)
}

#' Gui Combo Box
#'
#' Combo Box control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param active An integer (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the selection changed and 0 otherwise, and `active`, the 0-based index of the currently selected item (a single integer).
#'
#' @eval .family_seealso("gui_combo_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_combo_box(rectangle(50, 50, 200, 35), "Option A;Option B;Option C", 0L)
#' })
#' state$res$active  # index of selected item
#' img
#'
#' @export
gui_combo_box <- function(bounds, text, active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(active)) abort(paste0('`active` must be an integer, not ', friendly_typeof(active), '.'), call = NULL)
  gui_combo_box_(bounds, text, active)
}

#' Gui Dropdown Box
#'
#' Dropdown Box control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param active An integer (current value).
#' @param edit_mode A logical.
#'
#' @return A list with `result`, a single integer that is 1 when the user interacts (opens or closes the dropdown, or selects an item) and 0 otherwise, and `active`, the 0-based index of the currently selected item (a single integer).
#'
#' @eval .family_seealso("gui_dropdown_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_dropdown_box(rectangle(50, 50, 200, 35), "Red;Green;Blue", 1L, FALSE)
#' })
#' state$res$active  # index of selected item
#' img
#'
#' @export
gui_dropdown_box <- function(bounds, text, active, edit_mode) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(active)) abort(paste0('`active` must be an integer, not ', friendly_typeof(active), '.'), call = NULL)
  if (!is_bool(edit_mode)) abort(paste0('`edit_mode` must be a logical, not ', friendly_typeof(edit_mode), '.'), call = NULL)
  gui_dropdown_box_(bounds, text, active, edit_mode)
}

#' Gui Spinner
#'
#' Spinner control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param value An integer (current value).
#' @param min_value An integer.
#' @param max_value An integer.
#' @param edit_mode A logical.
#'
#' @return A list with `result`, a single integer that is 1 when the user confirms an edit (presses Enter or clicks outside) and 0 otherwise, and `value`, the current integer value (a single integer between `min_value` and `max_value`).
#'
#' @eval .family_seealso("gui_spinner")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_spinner(rectangle(50, 50, 180, 35), "Count:", 5L, 0L, 100L, FALSE)
#' })
#' state$res$value
#' img
#'
#' @export
gui_spinner <- function(bounds, text, value, min_value, max_value, edit_mode) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
  if (!is_int(min_value)) abort(paste0('`min_value` must be an integer, not ', friendly_typeof(min_value), '.'), call = NULL)
  if (!is_int(max_value)) abort(paste0('`max_value` must be an integer, not ', friendly_typeof(max_value), '.'), call = NULL)
  if (!is_bool(edit_mode)) abort(paste0('`edit_mode` must be a logical, not ', friendly_typeof(edit_mode), '.'), call = NULL)
  gui_spinner_(bounds, text, value, min_value, max_value, edit_mode)
}

#' Gui Value Box
#'
#' Value Box control, updates input text with numbers.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param value An integer (current value).
#' @param min_value An integer.
#' @param max_value An integer.
#' @param edit_mode A logical.
#'
#' @return A list with `result`, a single integer that is 1 when editing is confirmed and 0 otherwise, and `value`, the current integer value (a single integer between `min_value` and `max_value`).
#'
#' @eval .family_seealso("gui_value_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_value_box(rectangle(50, 50, 180, 35), "Score:", 42L, 0L, 999L, FALSE)
#' })
#' state$res$value
#' img
#'
#' @export
gui_value_box <- function(bounds, text, value, min_value, max_value, edit_mode) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
  if (!is_int(min_value)) abort(paste0('`min_value` must be an integer, not ', friendly_typeof(min_value), '.'), call = NULL)
  if (!is_int(max_value)) abort(paste0('`max_value` must be an integer, not ', friendly_typeof(max_value), '.'), call = NULL)
  if (!is_bool(edit_mode)) abort(paste0('`edit_mode` must be a logical, not ', friendly_typeof(edit_mode), '.'), call = NULL)
  gui_value_box_(bounds, text, value, min_value, max_value, edit_mode)
}

#' Gui Slider
#'
#' Slider control.
#'
#' @param bounds A rectangle.
#' @param text_left A string.
#' @param text_right A string.
#' @param value A number (current value).
#' @param min_value A number.
#' @param max_value A number.
#'
#' @return A list with `result`, a single integer that is 2 if the value changed and 0 otherwise, and `value`, the new slider position (a single number between `min_value` and `max_value`).
#'
#' @eval .family_seealso("gui_slider")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_slider(rectangle(100, 50, 300, 30), "0", "100", 60.0, 0.0, 100.0)
#' })
#' state$res$value
#' img
#'
#' @export
gui_slider <- function(bounds, text_left, text_right, value, min_value, max_value) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text_left)) abort(paste0('`text_left` must be a string, not ', friendly_typeof(text_left), '.'), call = NULL)
  if (!is_const_char_pointer(text_right)) abort(paste0('`text_right` must be a string, not ', friendly_typeof(text_right), '.'), call = NULL)
  if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
  if (!is_float(min_value)) abort(paste0('`min_value` must be a number, not ', friendly_typeof(min_value), '.'), call = NULL)
  if (!is_float(max_value)) abort(paste0('`max_value` must be a number, not ', friendly_typeof(max_value), '.'), call = NULL)
  gui_slider_(bounds, text_left, text_right, value, min_value, max_value)
}

#' Gui Slider Bar
#'
#' Slider Bar control.
#'
#' @param bounds A rectangle.
#' @param text_left A string.
#' @param text_right A string.
#' @param value A number (current value).
#' @param min_value A number.
#' @param max_value A number.
#'
#' @return A list with `result`, a single integer that is 2 if the value changed and 0 otherwise, and `value`, the new bar value (a single number between `min_value` and `max_value`).
#'
#' @eval .family_seealso("gui_slider_bar")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_slider_bar(rectangle(100, 50, 300, 30), "Min", "Max", 0.4, 0.0, 1.0)
#' })
#' state$res$value
#' img
#'
#' @export
gui_slider_bar <- function(bounds, text_left, text_right, value, min_value, max_value) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text_left)) abort(paste0('`text_left` must be a string, not ', friendly_typeof(text_left), '.'), call = NULL)
  if (!is_const_char_pointer(text_right)) abort(paste0('`text_right` must be a string, not ', friendly_typeof(text_right), '.'), call = NULL)
  if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
  if (!is_float(min_value)) abort(paste0('`min_value` must be a number, not ', friendly_typeof(min_value), '.'), call = NULL)
  if (!is_float(max_value)) abort(paste0('`max_value` must be a number, not ', friendly_typeof(max_value), '.'), call = NULL)
  gui_slider_bar_(bounds, text_left, text_right, value, min_value, max_value)
}

#' Gui Progress Bar
#'
#' Progress Bar control.
#'
#' @param bounds A rectangle.
#' @param text_left A string.
#' @param text_right A string.
#' @param value A number (current value).
#' @param min_value A number.
#' @param max_value A number.
#'
#' @return A list with `result`, a single integer that is 2 if the value changed and 0 otherwise, and `value`, the current progress value (a single number).
#'
#' @eval .family_seealso("gui_progress_bar")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_progress_bar(rectangle(100, 50, 300, 30), "0%", "100%", 0.65, 0.0, 1.0)
#' })
#' state$res$value
#' img
#'
#' @export
gui_progress_bar <- function(bounds, text_left, text_right, value, min_value, max_value) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text_left)) abort(paste0('`text_left` must be a string, not ', friendly_typeof(text_left), '.'), call = NULL)
  if (!is_const_char_pointer(text_right)) abort(paste0('`text_right` must be a string, not ', friendly_typeof(text_right), '.'), call = NULL)
  if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
  if (!is_float(min_value)) abort(paste0('`min_value` must be a number, not ', friendly_typeof(min_value), '.'), call = NULL)
  if (!is_float(max_value)) abort(paste0('`max_value` must be a number, not ', friendly_typeof(max_value), '.'), call = NULL)
  gui_progress_bar_(bounds, text_left, text_right, value, min_value, max_value)
}

#' Gui Status Bar
#'
#' Status Bar control, shows info text.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer, always 0 (the control is display-only and has no interaction).
#'
#' @eval .family_seealso("gui_status_bar")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_status_bar(rectangle(0, 450, 640, 30), "Ready  |  FPS: 60")
#' })
#'
#' @export
gui_status_bar <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_status_bar_(bounds, text)
}

#' Gui Dummy Rec
#'
#' Dummy control for placeholders.
#'
#' @param bounds A rectangle.
#' @param text A string.
#'
#' @return A single integer, always 0 (the control is a placeholder with no interaction).
#'
#' @eval .family_seealso("gui_dummy_rec")
#'
#' @examplesIf has_display()
#' raylibr_screenshot(function() {
#'   gui_dummy_rec(rectangle(50, 50, 300, 150), "Placeholder")
#' })
#'
#' @export
gui_dummy_rec <- function(bounds, text) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  gui_dummy_rec_(bounds, text)
}

#' Gui Grid
#'
#' Grid control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param spacing A number.
#' @param subdivs An integer.
#' @param mouse_cell A numeric vector of length 2 (current value).
#'
#' @return A list with `result`, a single integer that is 1 if the mouse is over a cell and 0 otherwise, and `mouse_cell`, a numeric vector of length 2 giving the (column, row) indices of the cell under the mouse (or (-1, -1) when the mouse is outside the grid).
#'
#' @eval .family_seealso("gui_grid")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_grid(rectangle(20, 20, 400, 300), "", 30.0, 3L, c(0, 0))
#' })
#' state$res$mouse_cell  # grid cell under the mouse pointer
#' img
#'
#' @export
gui_grid <- function(bounds, text, spacing, subdivs, mouse_cell) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_float(spacing)) abort(paste0('`spacing` must be a number, not ', friendly_typeof(spacing), '.'), call = NULL)
  if (!is_int(subdivs)) abort(paste0('`subdivs` must be an integer, not ', friendly_typeof(subdivs), '.'), call = NULL)
  if (!is_vector_2(mouse_cell)) abort(paste0('`mouse_cell` must be a numeric vector of length 2, not ', friendly_typeof(mouse_cell), '.'), call = NULL)
  gui_grid_(bounds, text, spacing, subdivs, mouse_cell)
}

#' Gui List View
#'
#' List View control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param scroll_index An integer (current value).
#' @param active An integer (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the selection changed and 0 otherwise, `scroll_index`, the new scroll offset (a single integer), and `active`, the 0-based index of the selected item (a single integer, or -1 if no item is selected).
#'
#' @eval .family_seealso("gui_list_view")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_list_view(
#'     rectangle(50, 20, 250, 200), "Apple;Banana;Cherry;Date;Elderberry", 0L, 1L
#'   )
#' })
#' state$res$active  # index of selected item
#' img
#'
#' @export
gui_list_view <- function(bounds, text, scroll_index, active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(scroll_index)) abort(paste0('`scroll_index` must be an integer, not ', friendly_typeof(scroll_index), '.'), call = NULL)
  if (!is_int(active)) abort(paste0('`active` must be an integer, not ', friendly_typeof(active), '.'), call = NULL)
  gui_list_view_(bounds, text, scroll_index, active)
}

#' Gui Tab Bar
#'
#' Tab Bar control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param hscroll An integer (current value).
#' @param active An integer (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the active tab changed, 4 if a tab-close was requested, and 0 otherwise, `hscroll`, the horizontal scroll offset (a single integer), and `active`, the 0-based index of the active tab (a single integer).
#'
#' @eval .family_seealso("gui_tab_bar")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_tab_bar(rectangle(20, 20, 500, 35), "Overview;Details;Settings", 0L, 0L)
#' })
#' state$res$active  # index of active tab
#' img
#'
#' @export
gui_tab_bar <- function(bounds, text, hscroll, active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_int(hscroll)) abort(paste0('`hscroll` must be an integer, not ', friendly_typeof(hscroll), '.'), call = NULL)
  if (!is_int(active)) abort(paste0('`active` must be an integer, not ', friendly_typeof(active), '.'), call = NULL)
  gui_tab_bar_(bounds, text, hscroll, active)
}

#' Gui Message Box
#'
#' Message Box control, displays a message.
#'
#' @param bounds A rectangle.
#' @param title A string.
#' @param message A string.
#' @param btn_text A string.
#' @param btn_active An integer (current value).
#'
#' @return A list with `result`, a single integer that is 1 if any button was activated and 0 otherwise, and `btn_active`, the 1-based index of the button clicked, or 0 if the window close button was used (a single integer).
#'
#' @eval .family_seealso("gui_message_box")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_message_box(
#'     rectangle(100, 100, 400, 200), "Confirm",
#'     "Are you sure you want to continue?", "Yes;No", 0L
#'   )
#' })
#' state$res$btn_active
#' img
#'
#' @export
gui_message_box <- function(bounds, title, message, btn_text, btn_active) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(title)) abort(paste0('`title` must be a string, not ', friendly_typeof(title), '.'), call = NULL)
  if (!is_const_char_pointer(message)) abort(paste0('`message` must be a string, not ', friendly_typeof(message), '.'), call = NULL)
  if (!is_const_char_pointer(btn_text)) abort(paste0('`btn_text` must be a string, not ', friendly_typeof(btn_text), '.'), call = NULL)
  if (!is_int(btn_active)) abort(paste0('`btn_active` must be an integer, not ', friendly_typeof(btn_active), '.'), call = NULL)
  gui_message_box_(bounds, title, message, btn_text, btn_active)
}

#' Gui Color Picker
#'
#' Color Picker control, includes Color bar controls.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param color A color (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the color changed and 0 otherwise, and `color`, the new selected color (an object of class `color`).
#'
#' @eval .family_seealso("gui_color_picker")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_color_picker(rectangle(50, 20, 200, 200), "", "steelblue")
#' })
#' state$res$color
#' img
#'
#' @export
gui_color_picker <- function(bounds, text, color) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  gui_color_picker_(bounds, text, color)
}

#' Gui Color Panel
#'
#' Color Panel control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param color A color (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the color changed and 0 otherwise, and `color`, the new selected color (an object of class `color`).
#'
#' @eval .family_seealso("gui_color_panel")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_color_panel(rectangle(50, 20, 300, 250), "", "royalblue")
#' })
#' state$res$color
#' img
#'
#' @export
gui_color_panel <- function(bounds, text, color) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  gui_color_panel_(bounds, text, color)
}

#' Gui Color Bar Alpha
#'
#' Color Bar Alpha control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param alpha A number (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the alpha changed and 0 otherwise, and `alpha`, the new alpha value (a single number in \[0.0, 1.0\]).
#'
#' @eval .family_seealso("gui_color_bar_alpha")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_color_bar_alpha(rectangle(50, 50, 400, 30), "", 0.75)
#' })
#' state$res$alpha
#' img
#'
#' @export
gui_color_bar_alpha <- function(bounds, text, alpha) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_float(alpha)) abort(paste0('`alpha` must be a number, not ', friendly_typeof(alpha), '.'), call = NULL)
  gui_color_bar_alpha_(bounds, text, alpha)
}

#' Gui Color Bar Hue
#'
#' Color Bar Hue control.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param value A number (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the hue changed and 0 otherwise, and `value`, the new hue angle in degrees (a single number in \[0.0, 359.0\]).
#'
#' @eval .family_seealso("gui_color_bar_hue")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_color_bar_hue(rectangle(50, 50, 30, 300), "", 180.0)
#' })
#' state$res$value  # hue angle in [0, 360]
#' img
#'
#' @export
gui_color_bar_hue <- function(bounds, text, value) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
  gui_color_bar_hue_(bounds, text, value)
}

#' Gui Color Picker Hsv
#'
#' Color Picker control, using Hue-Saturation-Value color data, includes Color bar controls.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param color_hsv A numeric vector of length 3 (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the color changed and 0 otherwise, and `color_hsv`, the updated HSV color as a numeric vector of length 3 (hue in degrees \[0, 360\], saturation and value each in \[0, 1\]).
#'
#' @eval .family_seealso("gui_color_picker_hsv")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_color_picker_hsv(rectangle(50, 20, 200, 200), "", c(210.0, 0.7, 0.8))
#' })
#' state$res$color_hsv  # hue, saturation, value
#' img
#'
#' @export
gui_color_picker_hsv <- function(bounds, text, color_hsv) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_vector_3(color_hsv)) abort(paste0('`color_hsv` must be a numeric vector of length 3, not ', friendly_typeof(color_hsv), '.'), call = NULL)
  gui_color_picker_hsv_(bounds, text, color_hsv)
}

#' Gui Color Panel Hsv
#'
#' Color Panel control, using Hue-Saturation-Value color data.
#'
#' @param bounds A rectangle.
#' @param text A string.
#' @param color_hsv A numeric vector of length 3 (current value).
#'
#' @return A list with `result`, a single integer that is 2 if the color changed and 0 otherwise, and `color_hsv`, the updated HSV color as a numeric vector of length 3 (hue in degrees \[0, 360\], saturation and value each in \[0, 1\]).
#'
#' @eval .family_seealso("gui_color_panel_hsv")
#'
#' @examplesIf has_display()
#' state <- new.env()
#' img <- raylibr_screenshot(function() {
#'   state$res <- gui_color_panel_hsv(rectangle(50, 20, 300, 250), "", c(200.0, 0.6, 0.9))
#' })
#' state$res$color_hsv  # hue, saturation, value
#' img
#'
#' @export
gui_color_panel_hsv <- function(bounds, text, color_hsv) {
  if (!is_rectangle(bounds)) abort(paste0('`bounds` must be a rectangle, not ', friendly_typeof(bounds), '.'), call = NULL)
  if (!is_const_char_pointer(text)) abort(paste0('`text` must be a string, not ', friendly_typeof(text), '.'), call = NULL)
  if (!is_vector_3(color_hsv)) abort(paste0('`color_hsv` must be a numeric vector of length 3, not ', friendly_typeof(color_hsv), '.'), call = NULL)
  gui_color_panel_hsv_(bounds, text, color_hsv)
}

