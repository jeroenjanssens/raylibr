# Do not edit by hand.

#' Test if object is a ray
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `ray`, otherwise `FALSE`.
#'
#' @examples
#' is_ray("not a ray")
#'
#' @eval .family_seealso("is_ray")
#'
#' @export
is_ray <- function(x) {
  inherits(x, "ray")
}


#' Ray
#'
#' Create a new ray object.
#'
#' @param position A numeric vector of length 3. Ray position (origin).
#' @param direction A numeric vector of length 3. Ray direction (normalized).
#'
#' @return An object of class `ray`: an external pointer to a raylib `Ray` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$position`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct Ray {
#'     Vector3 position;        // Ray position (origin)
#'     Vector3 direction;        // Ray direction (normalized)
#' } Ray;
#' ```
#'
#' @rdname ray
#'
#' @eval .family_seealso("ray")
#'
#' @examples
#' ray <- ray(c(0, 5, 0), c(0, 0, 0))
#' ray$position
#' ray$direction
#'
#' @export
ray <- function(position, direction) {
  if (!is_vector_3(position)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(position), '.'), call = NULL)
  if (!is_vector_3(direction)) abort(paste0('`direction` must be a numeric vector of length 3, not ', friendly_typeof(direction), '.'), call = NULL)
  ray_(position, direction)
}

ray_set <- function(o, field, value) {
  if (field == "position") {
    if (!is_vector_3(value)) abort(paste0('`position` must be a numeric vector of length 3, not ', friendly_typeof(value), '.'), call = NULL)
    ray_set_position_(o, value)
  } else if (field == "direction") {
    if (!is_vector_3(value)) abort(paste0('`direction` must be a numeric vector of length 3, not ', friendly_typeof(value), '.'), call = NULL)
    ray_set_direction_(o, value)
  } else {
    abort(paste0("`ray` has no property ", field , "."), call = NULL)
  }
}

ray_get <- function(o, field) {
  if (field == "position") {
    ray_get_position_(o)
  } else if (field == "direction") {
    ray_get_direction_(o)
  } else {
    abort(paste0("`ray` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.ray" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  ray_get(o, field)
}

#' @export
"$<-.ray" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  ray_set(o, field, value)
}

#' @export
.DollarNames.ray <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("position", "direction")
}

#' @export
"[.ray" <- `$.ray`

#' @export
"[[.ray" <- `$.ray`

#' @export
"[<-.ray" <- `$<-.ray`

#' @export
"[[<-.ray" <- `$<-.ray`

#' @export
print.ray <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.ray <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("ray(", res, ")")
}
