# Do not edit by hand.

#' Test if object is a camera_2d
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `camera_2d`, otherwise `FALSE`.
#'
#' @examples
#' is_camera_2d("not a camera_2d")
#'
#' @eval .family_seealso("is_camera_2d")
#'
#' @export
is_camera_2d <- function(x) {
  inherits(x, "camera_2d")
}


#' Camera 2d
#'
#' Create a new camera_2d object.
#'
#' @param offset A numeric vector of length 2. Camera offset (screen space offset from window origin, unscaled by DPI, real pixel size).
#' @param target A numeric vector of length 2. Camera target (world space target point that is mapped to screen space offset).
#' @param rotation A number. Camera rotation in degrees (pivots around target).
#' @param zoom A number. Camera zoom (scaling around target), must not be set to 0, set to 1.0f for no scale.
#'
#' @return An object of class `camera_2d`: an external pointer to a raylib `Camera2D` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$offset`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct Camera2D {
#'     Vector2 offset;        // Camera offset (screen space offset from window origin, unscaled by DPI, real pixel size)
#'     Vector2 target;        // Camera target (world space target point that is mapped to screen space offset)
#'     float rotation;        // Camera rotation in degrees (pivots around target)
#'     float zoom;        // Camera zoom (scaling around target), must not be set to 0, set to 1.0f for no scale
#' } Camera2D;
#' ```
#'
#' @rdname camera_2d
#'
#' @eval .family_seealso("camera_2d")
#'
#' @examples
#' cam <- camera_2d(c(100, 100), c(100, 100))
#' cam$offset
#' cam$target
#'
#' @export
camera_2d <- function(offset, target, rotation = 0, zoom = 1) {
  if (!is_vector_2(offset)) abort(paste0('`offset` must be a numeric vector of length 2, not ', friendly_typeof(offset), '.'), call = NULL)
  if (!is_vector_2(target)) abort(paste0('`target` must be a numeric vector of length 2, not ', friendly_typeof(target), '.'), call = NULL)
  if (!is_float(rotation)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(rotation), '.'), call = NULL)
  if (!is_float(zoom)) abort(paste0('`zoom` must be a number, not ', friendly_typeof(zoom), '.'), call = NULL)
  camera_2d_(offset, target, rotation, zoom)
}

camera_2d_set <- function(o, field, value) {
  if (field == "offset") {
    if (!is_vector_2(value)) abort(paste0('`offset` must be a numeric vector of length 2, not ', friendly_typeof(value), '.'), call = NULL)
    camera_2d_set_offset_(o, value)
  } else if (field == "target") {
    if (!is_vector_2(value)) abort(paste0('`target` must be a numeric vector of length 2, not ', friendly_typeof(value), '.'), call = NULL)
    camera_2d_set_target_(o, value)
  } else if (field == "rotation") {
    if (!is_float(value)) abort(paste0('`rotation` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    camera_2d_set_rotation_(o, value)
  } else if (field == "zoom") {
    if (!is_float(value)) abort(paste0('`zoom` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    camera_2d_set_zoom_(o, value)
  } else {
    abort(paste0("`camera_2d` has no property ", field , "."), call = NULL)
  }
}

camera_2d_get <- function(o, field) {
  if (field == "offset") {
    camera_2d_get_offset_(o)
  } else if (field == "target") {
    camera_2d_get_target_(o)
  } else if (field == "rotation") {
    camera_2d_get_rotation_(o)
  } else if (field == "zoom") {
    camera_2d_get_zoom_(o)
  } else {
    abort(paste0("`camera_2d` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.camera_2d" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  camera_2d_get(o, field)
}

#' @export
"$<-.camera_2d" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  camera_2d_set(o, field, value)
}

#' @export
.DollarNames.camera_2d <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("offset", "target", "rotation", "zoom")
}

#' @export
"[.camera_2d" <- `$.camera_2d`

#' @export
"[[.camera_2d" <- `$.camera_2d`

#' @export
"[<-.camera_2d" <- `$<-.camera_2d`

#' @export
"[[<-.camera_2d" <- `$<-.camera_2d`

#' @export
print.camera_2d <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.camera_2d <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("camera_2d(", res, ")")
}
