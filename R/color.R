# Do not edit by hand.

#' Test if object is a color
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `color`, otherwise `FALSE`.
#'
#' @examples
#' is_color("not a color")
#'
#' @eval .family_seealso("is_color")
#'
#' @export
is_color <- function(x) {
  inherits(x, "color")
}


#' Color
#'
#' Create a new color object.
#'
#' @param r A non-negative integer (0-255). Color red value.
#' @param g A non-negative integer (0-255). Color green value.
#' @param b A non-negative integer (0-255). Color blue value.
#' @param a A non-negative integer (0-255). Color alpha value.
#'
#' @return An object of class `color`: an external pointer to a raylib `Color` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$r`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct Color {
#'     unsigned char r;        // Color red value
#'     unsigned char g;        // Color green value
#'     unsigned char b;        // Color blue value
#'     unsigned char a;        // Color alpha value
#' } Color;
#' ```
#'
#' @rdname color
#'
#' @eval .family_seealso("color")
#'
#' @examples
#' col <- color(255L, 255L, 255L)
#' col$r
#' col$g
#'
#' @export
color <- function(r, g, b, a = 255) {
  if (!is_unsigned_char(r)) abort(paste0('`r` must be a non-negative integer (0-255), not ', friendly_typeof(r), '.'), call = NULL)
  if (!is_unsigned_char(g)) abort(paste0('`g` must be a non-negative integer (0-255), not ', friendly_typeof(g), '.'), call = NULL)
  if (!is_unsigned_char(b)) abort(paste0('`b` must be a non-negative integer (0-255), not ', friendly_typeof(b), '.'), call = NULL)
  if (!is_unsigned_char(a)) abort(paste0('`a` must be a non-negative integer (0-255), not ', friendly_typeof(a), '.'), call = NULL)
  color_(r, g, b, a)
}

color_set <- function(o, field, value) {
  if (field == "r") {
    if (!is_unsigned_char(value)) abort(paste0('`r` must be a non-negative integer (0-255), not ', friendly_typeof(value), '.'), call = NULL)
    color_set_r_(o, value)
  } else if (field == "g") {
    if (!is_unsigned_char(value)) abort(paste0('`g` must be a non-negative integer (0-255), not ', friendly_typeof(value), '.'), call = NULL)
    color_set_g_(o, value)
  } else if (field == "b") {
    if (!is_unsigned_char(value)) abort(paste0('`b` must be a non-negative integer (0-255), not ', friendly_typeof(value), '.'), call = NULL)
    color_set_b_(o, value)
  } else if (field == "a") {
    if (!is_unsigned_char(value)) abort(paste0('`a` must be a non-negative integer (0-255), not ', friendly_typeof(value), '.'), call = NULL)
    color_set_a_(o, value)
  } else {
    abort(paste0("`color` has no property ", field , "."), call = NULL)
  }
}

color_get <- function(o, field) {
  if (field == "r") {
    color_get_r_(o)
  } else if (field == "g") {
    color_get_g_(o)
  } else if (field == "b") {
    color_get_b_(o)
  } else if (field == "a") {
    color_get_a_(o)
  } else {
    abort(paste0("`color` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.color" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  color_get(o, field)
}

#' @export
"$<-.color" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  color_set(o, field, value)
}

#' @export
.DollarNames.color <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("r", "g", "b", "a")
}

#' @export
"[.color" <- `$.color`

#' @export
"[[.color" <- `$.color`

#' @export
"[<-.color" <- `$<-.color`

#' @export
"[[<-.color" <- `$<-.color`

#' @export
print.color <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.color <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("color(", res, ")")
}
