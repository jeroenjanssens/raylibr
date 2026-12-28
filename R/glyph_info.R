# Do not edit by hand.

#' Test if object is a glyph_info
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `glyph_info`, otherwise `FALSE`.
#'
#' @examples
#' is_glyph_info("not a glyph_info")
#'
#' @eval .family_seealso("is_glyph_info")
#'
#' @export
is_glyph_info <- function(x) {
  inherits(x, "glyph_info")
}


#' Glyph Info
#'
#' Create a new glyph_info object.
#'
#' @param value An integer. Character value (Unicode).
#' @param offset_x An integer. Character offset X when drawing.
#' @param offset_y An integer. Character offset Y when drawing.
#' @param advance_x An integer. Character advance position X.
#' @param image An image. Character image data.
#'
#' @return An object of class `glyph_info`: an external pointer to a raylib `GlyphInfo` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$value`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct GlyphInfo {
#'     int value;        // Character value (Unicode)
#'     int offsetX;        // Character offset X when drawing
#'     int offsetY;        // Character offset Y when drawing
#'     int advanceX;        // Character advance position X
#'     Image image;        // Character image data
#' } GlyphInfo;
#' ```
#'
#' @rdname glyph_info
#'
#' @eval .family_seealso("glyph_info")
#'
#' @examples
#' img <- gen_image_color(200, 200, "blue")
#' gly <- glyph_info(0L, 0L, 0L, 0L, img)
#' gly$value
#' gly$offset_x
#' unload_image(img)
#'
#' @export
glyph_info <- function(value, offset_x, offset_y, advance_x, image) {
  if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
  if (!is_int(offset_x)) abort(paste0('`offset_x` must be an integer, not ', friendly_typeof(offset_x), '.'), call = NULL)
  if (!is_int(offset_y)) abort(paste0('`offset_y` must be an integer, not ', friendly_typeof(offset_y), '.'), call = NULL)
  if (!is_int(advance_x)) abort(paste0('`advance_x` must be an integer, not ', friendly_typeof(advance_x), '.'), call = NULL)
  if (!is_image(image)) abort(paste0('`image` must be an image, not ', friendly_typeof(image), '.'), call = NULL)
  glyph_info_(value, offset_x, offset_y, advance_x, image)
}

glyph_info_set <- function(o, field, value) {
  if (field == "value") {
    if (!is_int(value)) abort(paste0('`value` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    glyph_info_set_value_(o, value)
  } else if (field == "offset_x") {
    if (!is_int(value)) abort(paste0('`offset_x` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    glyph_info_set_offset_x_(o, value)
  } else if (field == "offset_y") {
    if (!is_int(value)) abort(paste0('`offset_y` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    glyph_info_set_offset_y_(o, value)
  } else if (field == "advance_x") {
    if (!is_int(value)) abort(paste0('`advance_x` must be an integer, not ', friendly_typeof(value), '.'), call = NULL)
    glyph_info_set_advance_x_(o, value)
  } else if (field == "image") {
    if (!is_image(value)) abort(paste0('`image` must be an image, not ', friendly_typeof(value), '.'), call = NULL)
    glyph_info_set_image_(o, value)
  } else {
    abort(paste0("`glyph_info` has no property ", field , "."), call = NULL)
  }
}

glyph_info_get <- function(o, field) {
  if (field == "value") {
    glyph_info_get_value_(o)
  } else if (field == "offset_x") {
    glyph_info_get_offset_x_(o)
  } else if (field == "offset_y") {
    glyph_info_get_offset_y_(o)
  } else if (field == "advance_x") {
    glyph_info_get_advance_x_(o)
  } else if (field == "image") {
    glyph_info_get_image_(o)
  } else {
    abort(paste0("`glyph_info` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.glyph_info" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  glyph_info_get(o, field)
}

#' @export
"$<-.glyph_info" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  glyph_info_set(o, field, value)
}

#' @export
.DollarNames.glyph_info <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("value", "offset_x", "offset_y", "advance_x", "image")
}

#' @export
"[.glyph_info" <- `$.glyph_info`

#' @export
"[[.glyph_info" <- `$.glyph_info`

#' @export
"[<-.glyph_info" <- `$<-.glyph_info`

#' @export
"[[<-.glyph_info" <- `$<-.glyph_info`

#' @export
print.glyph_info <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.glyph_info <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("glyph_info(", res, ")")
}
