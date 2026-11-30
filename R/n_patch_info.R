# Do not edit by hand.

#' Test if object is a n_patch_info
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `n_patch_info`, otherwise `FALSE`.
#'
#' @examples
#' is_n_patch_info("not a n_patch_info")
#'
#' @eval .family_seealso("is_n_patch_info")
#'
#' @export
is_n_patch_info <- function(x) {
  inherits(x, "n_patch_info")
}


#' N Patch Info
#'
#' Create a new n_patch_info object.
#'
#' @param source A rectangle. Texture source rectangle.
#' @param left An integer. Left border offset.
#' @param top An integer. Top border offset.
#' @param right An integer. Right border offset.
#' @param bottom An integer. Bottom border offset.
#' @param layout An integer. Layout of the n-patch: 3x3, 1x3 or 3x1.
#'
#' @return An object of class `n_patch_info`: an external pointer to a raylib `NPatchInfo` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$source`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct NPatchInfo {
#'     Rectangle source;        // Texture source rectangle
#'     int left;        // Left border offset
#'     int top;        // Top border offset
#'     int right;        // Right border offset
#'     int bottom;        // Bottom border offset
#'     int layout;        // Layout of the n-patch: 3x3, 1x3 or 3x1
#' } NPatchInfo;
#' ```
#'
#' @rdname n_patch_info
#'
#' @eval .family_seealso("n_patch_info")
#'
#' @examples
#' n_p <- n_patch_info(rectangle(10, 10, 200, 100), 0L, 0L, 0L, 0L, 0L)
#' n_p$source
#' n_p$left
#'
#' @export
n_patch_info <- function(source, left, top, right, bottom, layout) {
  if (!is_rectangle(source)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(source), '.'), call = NULL)
  if (!is_int(left)) abort(paste0('`left` must be an integer, not ', friendly_typeof(left), '.'), call = NULL)
  if (!is_int(top)) abort(paste0('`top` must be an integer, not ', friendly_typeof(top), '.'), call = NULL)
  if (!is_int(right)) abort(paste0('`right` must be an integer, not ', friendly_typeof(right), '.'), call = NULL)
  if (!is_int(bottom)) abort(paste0('`bottom` must be an integer, not ', friendly_typeof(bottom), '.'), call = NULL)
  if (!is_int(layout)) abort(paste0('`layout` must be an integer, not ', friendly_typeof(layout), '.'), call = NULL)
  n_patch_info_(source, left, top, right, bottom, layout)
}

n_patch_info_set <- function(o, field, value) {
  if (field == "source") {
    if (!is_rectangle(value)) abort(paste0('`source` must be a rectangle, not ', friendly_typeof(value), '.'), call = NULL)
    n_patch_info_set_source_(o, value)
  } else if (field == "left") {
    if (!is_int(value)) abort(paste0('`left` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    n_patch_info_set_left_(o, value)
  } else if (field == "top") {
    if (!is_int(value)) abort(paste0('`top` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    n_patch_info_set_top_(o, value)
  } else if (field == "right") {
    if (!is_int(value)) abort(paste0('`right` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    n_patch_info_set_right_(o, value)
  } else if (field == "bottom") {
    if (!is_int(value)) abort(paste0('`bottom` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    n_patch_info_set_bottom_(o, value)
  } else if (field == "layout") {
    if (!is_int(value)) abort(paste0('`layout` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    n_patch_info_set_layout_(o, value)
  } else {
    abort(paste0("`n_patch_info` has no property ", field , "."), call = NULL)
  }
}

n_patch_info_get <- function(o, field) {
  if (field == "source") {
    n_patch_info_get_source_(o)
  } else if (field == "left") {
    n_patch_info_get_left_(o)
  } else if (field == "top") {
    n_patch_info_get_top_(o)
  } else if (field == "right") {
    n_patch_info_get_right_(o)
  } else if (field == "bottom") {
    n_patch_info_get_bottom_(o)
  } else if (field == "layout") {
    n_patch_info_get_layout_(o)
  } else {
    abort(paste0("`n_patch_info` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.n_patch_info" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  n_patch_info_get(o, field)
}

#' @export
"$<-.n_patch_info" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  n_patch_info_set(o, field, value)
}

#' @export
.DollarNames.n_patch_info <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("source", "left", "top", "right", "bottom", "layout")
}

#' @export
"[.n_patch_info" <- `$.n_patch_info`

#' @export
"[[.n_patch_info" <- `$.n_patch_info`

#' @export
"[<-.n_patch_info" <- `$<-.n_patch_info`

#' @export
"[[<-.n_patch_info" <- `$<-.n_patch_info`

#' @export
print.n_patch_info <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.n_patch_info <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("n_patch_info(", res, ")")
}
