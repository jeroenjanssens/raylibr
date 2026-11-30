# Do not edit by hand.

#' Test if object is a render_texture
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `render_texture`, otherwise `FALSE`.
#'
#' @examples
#' is_render_texture("not a render_texture")
#'
#' @eval .family_seealso("is_render_texture")
#'
#' @export
is_render_texture <- function(x) {
  inherits(x, "render_texture")
}


#' Render Texture
#'
#' Create a new render_texture object.
#'
#' @param id A non-negative integer. OpenGL framebuffer object id.
#' @param texture A texture. Color buffer attachment texture.
#' @param depth A texture. Depth buffer attachment texture.
#'
#' @return An object of class `render_texture`: an external pointer to a raylib `RenderTexture` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$id`.
#'
#' @note This class has been auto-generated from the following Raylib struct definition:
#'
#' ```
#' typedef struct RenderTexture {
#'     unsigned int id;        // OpenGL framebuffer object id
#'     Texture texture;        // Color buffer attachment texture
#'     Texture depth;        // Depth buffer attachment texture
#' } RenderTexture;
#' ```
#'
#' @rdname render_texture
#'
#' @eval .family_seealso("render_texture")
#'
#' @examples
#' ren <- render_texture(0L, texture(0L, 64L, 64L, 1L, 7L), texture(0L, 64L, 64L, 1L, 7L))
#' ren$id
#' ren$texture
#'
#' @export
render_texture <- function(id, texture, depth) {
  if (!is_unsigned_int(id)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(id), '.'), call = NULL)
  if (!is_texture(texture)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(texture), '.'), call = NULL)
  if (!is_texture(depth)) abort(paste0('`depth` must be a texture, not ', friendly_typeof(depth), '.'), call = NULL)
  render_texture_(id, texture, depth)
}

render_texture_set <- function(o, field, value) {
  if (field == "id") {
    if (!is_unsigned_int(value)) abort(paste0('`id` must be a non-negative integer, not ', friendly_typeof(value), '.'), call = NULL)
    render_texture_set_id_(o, value)
  } else if (field == "texture") {
    if (!is_texture(value)) abort(paste0('`texture` must be a texture, not ', friendly_typeof(value), '.'), call = NULL)
    render_texture_set_texture_(o, value)
  } else if (field == "depth") {
    if (!is_texture(value)) abort(paste0('`depth` must be a texture, not ', friendly_typeof(value), '.'), call = NULL)
    render_texture_set_depth_(o, value)
  } else {
    abort(paste0("`render_texture` has no property ", field , "."), call = NULL)
  }
}

render_texture_get <- function(o, field) {
  if (field == "id") {
    render_texture_get_id_(o)
  } else if (field == "texture") {
    render_texture_get_texture_(o)
  } else if (field == "depth") {
    render_texture_get_depth_(o)
  } else {
    abort(paste0("`render_texture` has no property ", field , "."), call = NULL)
  }
}

#' @export
"$.render_texture" <- function(o, field) {
  if (typeof(o) != "externalptr") return(NextMethod())
  render_texture_get(o, field)
}

#' @export
"$<-.render_texture" <- function(o, field, value) {
  if (typeof(o) != "externalptr") return(NextMethod())
  render_texture_set(o, field, value)
}

#' @export
.DollarNames.render_texture <- function(x, pattern) {
  if (typeof(x) != "externalptr") return(NextMethod())
  c("id", "texture", "depth")
}

#' @export
"[.render_texture" <- `$.render_texture`

#' @export
"[[.render_texture" <- `$.render_texture`

#' @export
"[<-.render_texture" <- `$<-.render_texture`

#' @export
"[[<-.render_texture" <- `$<-.render_texture`

#' @export
print.render_texture <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  cat(as.character(x), "\n")
}

#' @export
as.character.render_texture <- function(x, ...) {
  if (typeof(x) != "externalptr") return(NextMethod())
  fields <- .DollarNames(x)
  values <- vapply(fields, function(field) {
    val <- x[[field]]
    # Opaque structs, such as the image of a glyph_info, have no fields to show
    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))
    paste(as.character(val), collapse = ", ")
  }, character(1))
  res <- paste(fields, values, sep = " = ", collapse = ", ")
  paste0("render_texture(", res, ")")
}
