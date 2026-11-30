# Do not edit by hand.

#' Test if object is a rectangle
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `rectangle`, otherwise `FALSE`.
#'
#' @examples
#' is_rectangle("not a rectangle")
#'
#' @eval .family_seealso("is_rectangle")
#'
#' @export
is_rectangle <- function(x) {
  inherits(x, "rectangle")
}


#' Rectangle
#'
#' Create a new rectangle object.
#'
#' @param x A number. Rectangle top-left corner position x.
#' @param y A number. Rectangle top-left corner position y.
#' @param width A number. Rectangle width.
#' @param height A number. Rectangle height.
#'
#' @return An object of class `rectangle`: an external pointer to a raylib `Rectangle` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$x`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct Rectangle {
#'     float x;        // Rectangle top-left corner position x
#'     float y;        // Rectangle top-left corner position y
#'     float width;        // Rectangle width
#'     float height;        // Rectangle height
#' } Rectangle;
#' ```
#'
#' @rdname rectangle
#'
#' @eval .family_seealso("rectangle")
#'
#' @examples
#' rec <- rectangle(0.0, 0.0, 200.0, 100.0)
#' rec$x
#' rec$y
#'
#' @export
rectangle <- function(x, y, width, height) {
  if (!is_float(x)) abort(paste0('`x` must be a number, not ', friendly_typeof(x), '.'), call = NULL)
  if (!is_float(y)) abort(paste0('`y` must be a number, not ', friendly_typeof(y), '.'), call = NULL)
  if (!is_float(width)) abort(paste0('`width` must be a number, not ', friendly_typeof(width), '.'), call = NULL)
  if (!is_float(height)) abort(paste0('`height` must be a number, not ', friendly_typeof(height), '.'), call = NULL)
  rectangle_(x, y, width, height)
}

rectangle_set <- function(o, field, value) {
  if (field == "x") {
    if (!is_float(value)) abort(paste0('`x` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    rectangle_set_x_(o, value)
  } else if (field == "y") {
    if (!is_float(value)) abort(paste0('`y` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    rectangle_set_y_(o, value)
  } else if (field == "width") {
    if (!is_float(value)) abort(paste0('`width` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    rectangle_set_width_(o, value)
  } else if (field == "height") {
    if (!is_float(value)) abort(paste0('`height` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    rectangle_set_height_(o, value)
  } else {
    abort(paste0("`rectangle` has no property ", field , "."), call = NULL)
  }
}

rectangle_get <- function(o, field) {
  if (field == "x") {
    rectangle_get_x_(o)
  } else if (field == "y") {
    rectangle_get_y_(o)
  } else if (field == "width") {
    rectangle_get_width_(o)
  } else if (field == "height") {
    rectangle_get_height_(o)
  } else {
    abort(paste0("`rectangle` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.rectangle" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  rectangle_get(o, field)
}

#' @export
"$<-.rectangle" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  rectangle_set(o, field, value)
}

#' @export
.DollarNames.rectangle <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("x", "y", "width", "height")
}

#' @export
"[.rectangle" <- `$.rectangle`

#' @export
"[[.rectangle" <- `$.rectangle`

#' @export
"[<-.rectangle" <- `$<-.rectangle`

#' @export
"[[<-.rectangle" <- `$<-.rectangle`

#' @export
print.rectangle <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.rectangle <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("rectangle(", res, ")")
}
