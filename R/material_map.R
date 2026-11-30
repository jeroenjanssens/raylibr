# Do not edit by hand.

#' Test if object is a material_map
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `material_map`, otherwise `FALSE`.
#'
#' @examples
#' is_material_map("not a material_map")
#'
#' @eval .family_seealso("is_material_map")
#'
#' @export
is_material_map <- function(x) {
  inherits(x, "material_map")
}


#' Material Map
#'
#' Create a new material_map object.
#'
#' @param texture A texture. Material map texture.
#' @param color A color. Material map color.
#' @param value A number. Material map value.
#'
#' @return An object of class `material_map`: an external pointer to a raylib `MaterialMap` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$texture`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct MaterialMap {
#'     Texture2D texture;        // Material map texture
#'     Color color;        // Material map color
#'     float value;        // Material map value
#' } MaterialMap;
#' ```
#'
#' @rdname material_map
#'
#' @eval .family_seealso("material_map")
#'
#' @examples
#' mat <- material_map(texture(0L, 64L, 64L, 1L, 7L), "red", 0.0)
#' mat$texture
#' mat$color
#'
#' @export
material_map <- function(texture, color, value) {
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_color(color)) abort(paste0('`color` must be a color, not ', friendly_typeof(color), '.'), call = NULL)
  if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
  material_map_(texture, color, value)
}

material_map_set <- function(o, field, value) {
  if (field == "texture") {
    if (!is_texture(value)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(value), '.'), call = NULL)
    material_map_set_texture_(o, value)
  } else if (field == "color") {
    if (!is_color(value)) abort(paste0('`color` must be a color, not ', friendly_typeof(value), '.'), call = NULL)
    material_map_set_color_(o, value)
  } else if (field == "value") {
    if (!is_float(value)) abort(paste0('`value` must be a number, not ', friendly_typeof(value), '.'), call = NULL)
    material_map_set_value_(o, value)
  } else {
    abort(paste0("`material_map` has no property ", field , "."), call = NULL)
  }
}

material_map_get <- function(o, field) {
  if (field == "texture") {
    material_map_get_texture_(o)
  } else if (field == "color") {
    material_map_get_color_(o)
  } else if (field == "value") {
    material_map_get_value_(o)
  } else {
    abort(paste0("`material_map` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.material_map" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  material_map_get(o, field)
}

#' @export
"$<-.material_map" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  material_map_set(o, field, value)
}

#' @export
.DollarNames.material_map <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("texture", "color", "value")
}

#' @export
"[.material_map" <- `$.material_map`

#' @export
"[[.material_map" <- `$.material_map`

#' @export
"[<-.material_map" <- `$<-.material_map`

#' @export
"[[<-.material_map" <- `$<-.material_map`

#' @export
print.material_map <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.material_map <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("material_map(", res, ")")
}
