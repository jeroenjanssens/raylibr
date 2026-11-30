# Do not edit by hand.

#' Test if object is a bounding_box
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `bounding_box`, otherwise `FALSE`.
#'
#' @examples
#' is_bounding_box("not a bounding_box")
#'
#' @eval .family_seealso("is_bounding_box")
#'
#' @export
is_bounding_box <- function(x) {
  inherits(x, "bounding_box")
}


#' Bounding Box
#'
#' Create a new bounding_box object.
#'
#' @param min A numeric vector of length 3. Minimum vertex box-corner.
#' @param max A numeric vector of length 3. Maximum vertex box-corner.
#'
#' @return An object of class `bounding_box`: an external pointer to a raylib `BoundingBox` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$min`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct BoundingBox {
#'     Vector3 min;        // Minimum vertex box-corner
#'     Vector3 max;        // Maximum vertex box-corner
#' } BoundingBox;
#' ```
#'
#' @rdname bounding_box
#'
#' @eval .family_seealso("bounding_box")
#'
#' @examples
#' bou <- bounding_box(c(0, 0, 0), c(0, 0, 0))
#' bou$min
#' bou$max
#'
#' @export
bounding_box <- function(min, max) {
  if (!is_vector_3(min)) abort(paste0('`min` must be a numeric vector of length 3, not ', friendly_typeof(min), '.'), call = NULL)
  if (!is_vector_3(max)) abort(paste0('`max` must be a numeric vector of length 3, not ', friendly_typeof(max), '.'), call = NULL)
  bounding_box_(min, max)
}

bounding_box_set <- function(o, field, value) {
  if (field == "min") {
    if (!is_vector_3(value)) abort(paste0('`min` must be a numeric vector of length 3, not ', friendly_typeof(value), '.'), call = NULL)
    bounding_box_set_min_(o, value)
  } else if (field == "max") {
    if (!is_vector_3(value)) abort(paste0('`max` must be a numeric vector of length 3, not ', friendly_typeof(value), '.'), call = NULL)
    bounding_box_set_max_(o, value)
  } else {
    abort(paste0("`bounding_box` has no property ", field , "."), call = NULL)
  }
}

bounding_box_get <- function(o, field) {
  if (field == "min") {
    bounding_box_get_min_(o)
  } else if (field == "max") {
    bounding_box_get_max_(o)
  } else {
    abort(paste0("`bounding_box` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.bounding_box" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  bounding_box_get(o, field)
}

#' @export
"$<-.bounding_box" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  bounding_box_set(o, field, value)
}

#' @export
.DollarNames.bounding_box <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("min", "max")
}

#' @export
"[.bounding_box" <- `$.bounding_box`

#' @export
"[[.bounding_box" <- `$.bounding_box`

#' @export
"[<-.bounding_box" <- `$<-.bounding_box`

#' @export
"[[<-.bounding_box" <- `$<-.bounding_box`

#' @export
print.bounding_box <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.bounding_box <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("bounding_box(", res, ")")
}
