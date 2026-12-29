#!/usr/bin/env Rscript
# Code generator for raylibr
# Reads raylib_api.json and generates C++ and R binding code.
#
# Usage: Rscript data-raw/generate.R
#   Then: Rcpp::compileAttributes()

library(jsonlite)

api <- fromJSON("data-raw/raylib_api.json")

# --- Stable R arguments -------------------------------------------------------
# Raylib sometimes renames or reorders the parameters of a function. In C that's
# harmless or a compile error, but in R it breaks calls that name their
# arguments, or silently changes calls that don't. So the R functions keep the
# argument names and order they had. The C signature on the help page is
# Raylib's own.

# C function -> c(<name in Raylib> = "<name kept in R>"), both in C style
renamed_params <- list(
  # Raylib 6.2
  DrawTextureRec              = c(rec = "source"),
  DrawTexturePro              = c(srcrec = "source", dstrec = "dest"),
  DrawTextureNPatch           = c(dstrec = "dest"),
  SetShapesTexture            = c(rec = "source"),
  DrawBillboardRec            = c(rec = "source"),
  DrawBillboardPro            = c(rec = "source"),
  DrawCylinder                = c(sides = "slices"),
  DrawCylinderWires           = c(sides = "slices"),
  DrawPolyLinesEx             = c(thick = "lineThick"),
  DrawRectangleLinesEx        = c(thick = "lineThick"),
  DrawRectangleRoundedLinesEx = c(thick = "lineThick"),
  DrawRectangleGradientEx     = c(col1 = "topLeft", col2 = "bottomLeft",
                                  col3 = "bottomRight", col4 = "topRight")
)

# C function -> the names of Raylib's parameters, in the order of the R arguments
reordered_params <- list(
  # Raylib 6.2 swapped slices and rings
  DrawCapsule      = c("startPos", "endPos", "radius", "slices", "rings", "color"),
  DrawCapsuleWires = c("startPos", "endPos", "radius", "slices", "rings", "color")
)

# Keep Raylib's own signature for the help pages, and the position of each of
# its parameters among the R arguments (c_order) for the calls in C++
api$functions$c_params <- vapply(api$functions$params, function(p) {
  if (is.null(p) || nrow(p) == 0) "void" else paste(p$type, p$name, collapse = ", ")
}, "")
for (fn in names(reordered_params)) {
  i <- match(fn, api$functions$name)
  p <- api$functions$params[[i]]
  order <- match(reordered_params[[fn]], p$name)
  stopifnot(!is.na(i), identical(sort(order), seq_len(nrow(p))))
  if (identical(order, seq_len(nrow(p)))) stop(fn, "() no longer needs to be in reordered_params")
  p <- p[order, ]
  p$c_order <- order(order)
  api$functions$params[[i]] <- p
}
for (fn in names(renamed_params)) {
  i <- match(fn, api$functions$name)
  j <- match(names(renamed_params[[fn]]), api$functions$params[[i]]$name)
  if (anyNA(c(i, j))) stop("renamed_params doesn't match the parameters of ", fn, "()")
  api$functions$params[[i]]$name[j] <- renamed_params[[fn]]
}

# Descriptions that don't fit the R function (see returns_true_on_success)
api$functions$description[api$functions$name == "ChangeDirectory"] <- "Change working directory"

# The arguments of a call to a Raylib function, in the order of its C parameters
in_c_order <- function(args, params) {
  if (is.null(params$c_order)) args else args[params$c_order]
}

escape_rd <- function(x) {
  x <- gsub("[", "\\\\[", x, fixed = TRUE)
  gsub("]", "\\\\]", x, fixed = TRUE)
}

# --- Configuration -----------------------------------------------------------

# Type mappings: Raylib C type -> list(cpp, r_check, r_label, r_param_doc)
type_map <- list(
  "int"            = list(cpp = "int",           check = "is_int",                label = "An integer"),
  "unsigned int"   = list(cpp = "unsigned int",  check = "is_unsigned_int",       label = "A non-negative integer"),
  "float"          = list(cpp = "float",         check = "is_float",             label = "A number"),
  "double"         = list(cpp = "double",        check = "is_float",             label = "A number"),
  "bool"           = list(cpp = "bool",          check = "is_bool",              label = "A logical"),
  "const char *"   = list(cpp = "const char *",  check = "is_const_char_pointer", label = "A string"),
  "char *"         = list(cpp = "const char *",  check = "is_const_char_pointer", label = "A string"),
  "unsigned char"  = list(cpp = "unsigned int",  check = "is_unsigned_char",      label = "A non-negative integer (0-255)"),
  "Color"          = list(cpp = "Color",         check = "is_color",             label = "A color"),
  "Vector2"        = list(cpp = "Vector2",       check = "is_vector_2",          label = "A numeric vector of length 2"),
  "Vector3"        = list(cpp = "Vector3",       check = "is_vector_3",          label = "A numeric vector of length 3"),
  "Vector4"        = list(cpp = "Vector4",       check = "is_vector_4",          label = "A numeric vector of length 4"),
  "Quaternion"     = list(cpp = "Vector4",       check = "is_vector_4",          label = "A numeric vector of length 4"),
  "Matrix"         = list(cpp = "RaylibMatrix",  check = "is_raylib_matrix",     label = "A 4x4 numeric matrix"),
  "Rectangle"      = list(cpp = "Rectangle",     check = "is_rectangle",         label = "A rectangle"),
  "Image"          = list(cpp = "Image",         check = "is_image",             label = "An image"),
  # The image itself, which the function changes in place; see image_checks
  "Image *"        = list(cpp = "SEXP",          check = "is_image",             label = "An image"),
  "Texture2D"      = list(cpp = "Texture2D",     check = "is_texture",           label = "A texture"),
  "Texture"        = list(cpp = "Texture2D",     check = "is_texture",           label = "A texture"),
  "RenderTexture2D"= list(cpp = "RenderTexture2D", check = "is_render_texture",  label = "A render texture"),
  "RenderTexture"  = list(cpp = "RenderTexture2D", check = "is_render_texture",  label = "A render texture"),
  "Font"           = list(cpp = "Font",          check = "is_font",              label = "A font"),
  "Camera3D"       = list(cpp = "Camera3D",      check = "is_camera_3d",         label = "A camera_3d"),
  "Camera"         = list(cpp = "Camera3D",      check = "is_camera_3d",         label = "A camera_3d"),
  "Camera2D"       = list(cpp = "Camera2D",      check = "is_camera_2d",         label = "A camera_2d"),
  "Shader"         = list(cpp = "Shader",        check = "is_shader",            label = "A shader"),
  "Ray"            = list(cpp = "Ray",           check = "is_ray",               label = "A ray"),
  "RayCollision"   = list(cpp = "RayCollision",  check = "is_ray_collision",     label = "A ray_collision"),
  "BoundingBox"    = list(cpp = "BoundingBox",   check = "is_bounding_box",      label = "A bounding_box"),
  "Mesh"           = list(cpp = "Mesh",          check = "is_mesh",              label = "A mesh"),
  "Material"       = list(cpp = "Material",      check = "is_material",          label = "A material"),
  "MaterialMap"    = list(cpp = "MaterialMap",    check = "is_material_map",      label = "A material_map"),
  "Model"          = list(cpp = "Model",         check = "is_model",             label = "A model"),
  "ModelAnimation" = list(cpp = "ModelAnimation", check = "is_model_animation",  label = "A model_animation"),
  "Transform"      = list(cpp = "Transform",     check = "is_raylib_transform",  label = "A raylib_transform"),
  "BoneInfo"       = list(cpp = "BoneInfo",      check = "is_bone_info",         label = "A bone_info"),
  "Wave"           = list(cpp = "Wave",          check = "is_wave",              label = "A wave"),
  "Sound"          = list(cpp = "Sound",         check = "is_sound",             label = "A sound"),
  "Music"          = list(cpp = "Music",         check = "is_music",             label = "A music"),
  "AudioStream"    = list(cpp = "AudioStream",   check = "is_audio_stream",      label = "An audio_stream"),
  "NPatchInfo"     = list(cpp = "NPatchInfo",    check = "is_n_patch_info",      label = "An n_patch_info"),
  "GlyphInfo"      = list(cpp = "GlyphInfo",     check = "is_glyph_info",        label = "A glyph_info"),
  "VrDeviceInfo"   = list(cpp = "VrDeviceInfo",  check = "is_vr_device_info",    label = "A vr_device_info"),
  "VrStereoConfig" = list(cpp = "VrStereoConfig", check = "is_vr_stereo_config", label = "A vr_stereo_config")
)

# Return type mappings
return_map <- list(
  "void"           = list(r_doc = NULL),
  "bool"           = list(r_doc = "A logical"),
  "int"            = list(r_doc = "An integer"),
  "unsigned int"   = list(r_doc = "An integer"),
  "float"          = list(r_doc = "A number"),
  "double"         = list(r_doc = "A number"),
  "long"           = list(r_doc = "A number"),
  "const char *"   = list(r_doc = "A string"),
  "char *"         = list(r_doc = "A string"),
  "Color"          = list(r_doc = "A color"),
  "Vector2"        = list(r_doc = "A numeric vector of length 2"),
  "Vector3"        = list(r_doc = "A numeric vector of length 3"),
  "Vector4"        = list(r_doc = "A numeric vector of length 4"),
  "Rectangle"      = list(r_doc = "A rectangle"),
  "Image"          = list(r_doc = "An image"),
  "Texture2D"      = list(r_doc = "A texture"),
  "Texture"        = list(r_doc = "A texture"),
  "RenderTexture2D"= list(r_doc = "A render texture"),
  "RenderTexture"  = list(r_doc = "A render texture"),
  "Font"           = list(r_doc = "A font"),
  "Camera3D"       = list(r_doc = "A camera_3d"),
  "Camera2D"       = list(r_doc = "A camera_2d"),
  "Shader"         = list(r_doc = "A shader"),
  "Ray"            = list(r_doc = "A ray"),
  "RayCollision"   = list(r_doc = "A ray_collision"),
  "BoundingBox"    = list(r_doc = "A bounding_box"),
  "Mesh"           = list(r_doc = "A mesh"),
  "Material"       = list(r_doc = "A material"),
  "MaterialMap"    = list(r_doc = "A material_map"),
  "Model"          = list(r_doc = "A model"),
  "ModelAnimation" = list(r_doc = "A model_animation"),
  "Transform"      = list(r_doc = "A raylib_transform"),
  "Wave"           = list(r_doc = "A wave"),
  "Sound"          = list(r_doc = "A sound"),
  "Music"          = list(r_doc = "A music"),
  "AudioStream"    = list(r_doc = "An audio_stream"),
  "NPatchInfo"     = list(r_doc = "An n_patch_info"),
  "GlyphInfo"      = list(r_doc = "A glyph_info"),
  "Matrix"         = list(r_doc = "A 4x4 numeric matrix"),
  "Quaternion"     = list(r_doc = "A numeric vector of length 4"),
  "unsigned char"  = list(r_doc = "An integer"),
  "BoneInfo"       = list(r_doc = "A bone_info"),
  "VrDeviceInfo"   = list(r_doc = "A vr_device_info"),
  "VrStereoConfig" = list(r_doc = "A vr_stereo_config"),
  "Camera"         = list(r_doc = "A camera_3d")
)

# Rd titles must be capitalized; tools::toTitleCase() keeps small words such
# as "log" and "n" in lowercase, also at the start
snake_to_title <- function(x) {
  sub("^(.)", "\\U\\1", tools::toTitleCase(gsub("_", " ", x)), perl = TRUE)
}

# Return value documentation -------------------------------------------------
# data-raw/return_values.csv holds the @return text of every generated
# function that returns a value: the structure (class, type, length) and
# what the value means. Functions that return nothing get a text based on
# their name. Generation stops when a function that returns a value has no
# text in the file.
return_values <- utils::read.csv("data-raw/return_values.csv", encoding = "UTF-8",
                                 stringsAsFactors = FALSE)
stopifnot(!anyDuplicated(return_values$name))
values_used <- new.env()
values_missing <- new.env()

void_return_text <- function(cname, param_names) {
  if (grepl("^(Draw|rlDraw|ClearBackground$|GuiDrawIcon$)", cname)) {
    "No return value, called for the side effect of drawing."
  } else if (grepl("^(Unload|rlUnload)", cname) && length(param_names) > 0) {
    paste0("No return value, called for the side effect of freeing the memory used by `",
           param_names[1], "`.")
  } else {
    "No return value, called for side effects."
  }
}

return_lines <- function(snake, cname, ret_type, param_names = character(0), image_param = NULL) {
  i <- match(snake, return_values$name)
  if (!is.na(i)) {
    assign(snake, TRUE, envir = values_used)
    text <- return_values$value[i]
  } else if (!is.null(image_param)) {
    text <- paste0("`", image_param, "`, invisibly. The image is changed in place, so the result ",
                   "doesn't need to be assigned. Use [image_copy()] first to keep the original.")
  } else if (ret_type == "void") {
    text <- void_return_text(cname, param_names)
  } else {
    assign(snake, TRUE, envir = values_missing)
    return(character(0))
  }
  c(paste0("#' @return ", text), "#'")
}

# Hand-written examples live in data-raw/examples/<name>.R and take
# precedence over generated ones. The first line of a file may be
#   "# examplesIf: <condition>" to run the example only if the condition holds
#     (e.g. has_display() for examples that open a window or audio device), or
#   "# same as: <name>" to reuse the example of a related function.
# Every function needs an example that R CMD check can run: generation stops
# when a function has neither a generated nor a hand-written example.
examples_used <- new.env()
read_example <- function(snake) {
  path <- file.path("data-raw", "examples", paste0(snake, ".R"))
  if (!file.exists(path)) return(NULL)
  assign(snake, TRUE, envir = examples_used)
  ex <- readLines(path)
  if (grepl("^# same as: ", ex[1])) return(read_example(sub("^# same as: ", "", ex[1])))
  tag <- "#' @examples"
  if (grepl("^# examplesIf: ", ex[1])) {
    tag <- paste0("#' @examplesIf ", sub("^# examplesIf: ", "", ex[1]))
    ex <- ex[-1]
  }
  c(tag, ifelse(nzchar(ex), paste0("#' ", ex), "#'"))
}
examples_missing <- new.env()
missing_example <- function(snake) {
  assign(snake, TRUE, envir = examples_missing)
}

# Example value generation for @examples in documentation
get_example_value <- function(type, param_name = "") {
  pn <- tolower(param_name)
  if (type %in% c("int", "unsigned int")) {
    if (grepl("width", pn)) return("800L")
    if (grepl("height", pn)) return("450L")
    if (pn %in% c("pos_x", "start_pos_x", "center_x", "end_pos_x", "x")) return("100L")
    if (pn %in% c("pos_y", "start_pos_y", "center_y", "end_pos_y", "y")) return("100L")
    if (grepl("font_size", pn)) return("20L")
    if (grepl("fps", pn)) return("60L")
    if (grepl("slices|segments", pn)) return("16L")
    if (grepl("rings", pn)) return("8L")
    if (grepl("seed", pn)) return("42L")
    if (pn %in% c("loc_index", "map_type", "mode", "layout", "index", "frame")) return("0L")
    if (grepl("size", pn)) return("32L")
    if (grepl("count", pn)) return("10L")
    if (grepl("^checks_", pn)) return("40L")
    if (grepl("cols|columns", pn)) return("4L")
    if (grepl("rows", pn)) return("4L")
    return("0L")
  }
  if (type == "unsigned char") return("255L")
  if (type %in% c("float", "double")) {
    if (grepl("radius|outer_radius|inner_radius", pn)) return("50.0")
    if (grepl("thick|line_thick", pn)) return("2.0")
    if (grepl("rotation|angle|start_angle|end_angle", pn)) return("0.0")
    if (grepl("scale|zoom", pn)) return("1.0")
    if (grepl("speed", pn)) return("1.0")
    if (grepl("width", pn)) return("200.0")
    if (grepl("height", pn)) return("100.0")
    if (grepl("length", pn)) return("100.0")
    if (grepl("spacing", pn)) return("1.0")
    if (grepl("fovy|fov", pn)) return("70.0")
    if (grepl("volume", pn)) return("0.5")
    if (grepl("pitch", pn)) return("1.0")
    if (grepl("pan", pn)) return("0.5")
    if (grepl("value|min|max", pn)) return("0.0")
    if (grepl("aspect", pn)) return("1.78")
    if (grepl("distance|delta|size", pn)) return("1.0")
    return("0.0")
  }
  if (type == "bool") return("TRUE")
  if (type %in% c("const char *", "char *")) {
    if (grepl("file", pn) && grepl("font", pn)) return('"font.ttf"')
    if (grepl("file_name|file_path|path", pn)) return('"file.png"')
    if (grepl("title", pn)) return('"My Window"')
    if (grepl("text|message|label", pn)) return('"Hello"')
    if (grepl("url", pn)) return('"https://example.com"')
    if (grepl("extension|ext", pn)) return('".png"')
    if (grepl("vs_file_name", pn)) return('""')
    if (grepl("fs_file_name", pn)) return('"shader.fs"')
    return('"text"')
  }
  if (type == "Color") return('"red"')
  if (type == "Vector2") return("c(100, 100)")
  if (type == "Vector3") {
    if (grepl("up", pn)) return("c(0, 1, 0)")
    if (grepl("target", pn)) return("c(0, 0, 0)")
    if (grepl("position|pos", pn)) return("c(0, 5, 0)")
    if (grepl("size|scale", pn)) return("c(1, 1, 1)")
    return("c(0, 0, 0)")
  }
  if (type %in% c("Vector4", "Quaternion")) return("c(0, 0, 0, 1)")
  if (type == "Matrix") return("diag(4)")
  if (type == "Rectangle") return("rectangle(10, 10, 200, 100)")
  if (type == "Image") return('gen_image_color(200, 200, "blue")')
  if (type %in% c("Texture2D", "Texture")) return("texture(0L, 64L, 64L, 1L, 7L)")  # A struct; needs no window
  if (type %in% c("RenderTexture2D", "RenderTexture")) return("load_render_texture(800, 450)")
  if (type == "Font") return("get_font_default()")
  if (type %in% c("Camera3D", "Camera")) return("camera_3d(c(0, 10, 10))")
  if (type == "Camera2D") return("camera_2d(c(400, 300), c(0, 0))")
  if (type == "Shader") return('load_shader("", "shader.fs")')
  if (type == "Ray") return("ray(c(0, 0, 0), c(0, 0, 1))")
  if (type == "RayCollision") return("ray_collision(TRUE, 1.0, c(0, 0, 5), c(0, 0, -1))")
  if (type == "BoundingBox") return("bounding_box(c(-1, -1, -1), c(1, 1, 1))")
  if (type == "Mesh") return("gen_mesh_cube(1.0, 1.0, 1.0)")
  if (type == "Material") return("load_material_default()")
  if (type == "MaterialMap") return('material_map(texture, "white", 1.0)')
  if (type == "Model") return('load_model("model.obj")')
  if (type == "ModelAnimation") return("anim")
  if (type == "Transform") return("raylib_transform(c(0, 0, 0), c(0, 0, 0, 1), c(1, 1, 1))")
  if (type == "Wave") return('load_wave("sound.wav")')
  if (type == "Sound") return('load_sound("sound.wav")')
  if (type == "Music") return('load_music_stream("music.mp3")')
  if (type == "AudioStream") return("load_audio_stream(44100L, 16L, 1L)")
  if (type == "NPatchInfo") return("n_patch_info(rectangle(0, 0, 64, 64), 16L, 16L, 16L, 16L, 0L)")
  if (type == "GlyphInfo") return("glyph_info(65L, 0L, 0L, 16L)")
  if (type == "BoneInfo") return("bone")
  if (type == "VrDeviceInfo") return("device")
  if (type == "VrStereoConfig") return("config")
  "value"
}

# Determine whether a function's example can run without GPU/window/audio
is_safe_example <- function(func_name) {
  safe_patterns <- c(
    "^CheckCollision", "^GetCollisionRec$",
    "^GetRayCollisionBox$", "^GetRayCollisionSphere$",
    "^GetRayCollisionTriangle$", "^GetRayCollisionQuad$",
    "^ColorNormalize$", "^ColorFromNormalized$", "^ColorToHSV$",
    "^ColorFromHSV$", "^ColorTint$", "^ColorBrightness$",
    "^ColorContrast$", "^ColorAlpha$", "^ColorAlphaBlend$",
    "^ColorLerp$", "^ColorToInt$", "^GetColor$", "^Fade$",
    "^GetPixelDataSize$", "^GetRandomValue$", "^SetRandomSeed$"
  )
  any(sapply(safe_patterns, function(p) grepl(p, func_name)))
}

# Classify Draw* functions for visual screenshot examples
classify_draw_example <- function(func_name, param_types) {
  if (!grepl("^Draw", func_name)) return("none")
  resource_types <- c("Texture2D", "Texture", "Font", "Model", "Mesh",
                      "Material", "Camera3D", "Camera", "Camera2D",
                      "NPatchInfo", "Ray", "BoundingBox")
  if (any(param_types %in% resource_types)) return("none")
  if ("Vector3" %in% param_types || func_name == "DrawGrid") return("3d")
  "2d"
}

# Example values tuned for a 400x300 screenshot viewport (2D)
get_screenshot_example_value <- function(type, param_name = "") {
  pn <- tolower(param_name)
  if (type %in% c("int", "unsigned int")) {
    if (grepl("center_x", pn)) return("200L")
    if (grepl("center_y", pn)) return("150L")
    if (pn %in% c("pos_x", "x")) return("100L")
    if (pn %in% c("pos_y", "y")) return("100L")
    if (pn == "start_pos_x") return("50L")
    if (pn == "start_pos_y") return("250L")
    if (pn == "end_pos_x") return("350L")
    if (pn == "end_pos_y") return("50L")
    if (grepl("width", pn)) return("200L")
    if (grepl("height", pn)) return("100L")
    if (grepl("font_size", pn)) return("30L")
    if (grepl("segments", pn)) return("36L")
    if (grepl("sides", pn)) return("6L")
    if (grepl("slices", pn)) return("10L")
    return("0L")
  }
  if (type == "unsigned char") return("255L")
  if (type %in% c("float", "double")) {
    if (grepl("radius|outer_radius", pn)) return("80.0")
    if (grepl("inner_radius", pn)) return("40.0")
    if (grepl("thick|line_thick", pn)) return("3.0")
    if (grepl("start_angle", pn)) return("0.0")
    if (grepl("end_angle", pn)) return("270.0")
    if (grepl("rotation|angle", pn)) return("0.0")
    if (grepl("roundness", pn)) return("0.3")
    if (grepl("scale|zoom", pn)) return("1.0")
    if (grepl("spacing", pn)) return("1.0")
    if (grepl("width", pn)) return("200.0")
    if (grepl("height", pn)) return("100.0")
    if (grepl("length", pn)) return("100.0")
    return("0.0")
  }
  if (type == "bool") return("TRUE")
  if (type %in% c("const char *", "char *")) {
    if (grepl("text|message|label", pn)) return('"Hello"')
    return('"text"')
  }
  if (type == "Color") return('"red"')
  if (type == "Vector2") {
    if (grepl("center|position|pos$", pn)) return("c(200, 150)")
    if (grepl("start", pn)) return("c(50, 250)")
    if (grepl("end", pn)) return("c(350, 50)")
    if (grepl("size", pn)) return("c(200, 150)")
    if (grepl("origin", pn)) return("c(0, 0)")
    if (grepl("v1|p1", pn)) return("c(200, 50)")
    if (grepl("v2|p2", pn)) return("c(100, 250)")
    if (grepl("v3|p3", pn)) return("c(300, 250)")
    if (grepl("v4|p4", pn)) return("c(350, 100)")
    return("c(200, 150)")
  }
  if (type == "Rectangle") return("rectangle(100, 75, 200, 150)")
  get_example_value(type, param_name)
}

# Example values for 3D screenshot (objects at origin, camera at (4,4,4))
get_screenshot_example_value_3d <- function(type, param_name = "") {
  pn <- tolower(param_name)
  if (type %in% c("int", "unsigned int")) {
    if (grepl("slices", pn)) return("16L")
    if (grepl("rings", pn)) return("16L")
    if (grepl("segments|sides", pn)) return("16L")
    return("0L")
  }
  if (type %in% c("float", "double")) {
    if (grepl("radius|top_radius|bottom_radius", pn)) return("1.0")
    if (grepl("width|height|length|size", pn)) return("2.0")
    if (grepl("spacing", pn)) return("1.0")
    if (grepl("rotation|angle", pn)) return("0.0")
    return("0.0")
  }
  if (type == "Color") return('"red"')
  if (type == "Vector2") return("c(4, 4)")
  if (type == "Vector3") {
    if (grepl("start|p1|v1", pn)) return("c(-1, 0, 0)")
    if (grepl("end|p2|v2", pn)) return("c(1, 0, 0)")
    if (grepl("p3|v3", pn)) return("c(0, 1, 0)")
    if (grepl("size|scale", pn)) return("c(2, 2, 2)")
    if (grepl("axis", pn)) return("c(0, 1, 0)")
    return("c(0, 0, 0)")
  }
  get_example_value(type, param_name)
}

# Per-function parameter defaults (PascalCase C name -> list of snake_case param = "R expression"))
function_defaults <- list(
  InitWindow       = list(width = "640L", height = "480L", title = '"raylibr"'),
  ClearBackground  = list(color = '"white"'),
  SetTargetFPS     = list(fps = "60L"),
  DrawText         = list(color = '"black"'),
  DrawGrid         = list(slices = "10L", spacing = "1"),
  LoadShader       = list(vs_file_name = '""'),
  DrawFPS          = list(pos_x = "10L", pos_y = "10L")
)

# Functions to skip (pointer params we can't auto-wrap, internal, or manually handled)
skip_functions <- c(
  # Manually handled in R/extra.R or src/manual_wrappers.cpp
  "SetShaderValue", "SetShaderValueV",
  "LoadFontEx",
  "UpdateCamera", "UpdateCameraPro",
  "DrawLineStrip", "DrawTriangleFan", "DrawTriangleStrip",
  "DrawTriangleStrip3D",
  "DrawSplineLinear", "DrawSplineBasis", "DrawSplineCatmullRom",
  "DrawSplineBezierQuadratic", "DrawSplineBezierCubic",
  "WaveCrop", "WaveFormat",
  "SetMaterialTexture", "SetModelMeshMaterial",
  "GenMeshTangents", "UploadMesh",
  "DrawMeshInstanced",
  # Callback / function pointer params (can't wrap)
  "SetTraceLogCallback", "SetLoadFileDataCallback", "SetSaveFileDataCallback",
  "SetLoadFileTextCallback", "SetSaveFileTextCallback",
  "SetAudioStreamCallback",
  "AttachAudioStreamProcessor", "DetachAudioStreamProcessor",
  "AttachAudioMixedProcessor", "DetachAudioMixedProcessor",
  # Memory management (not meaningful in R)
  "MemAlloc", "MemRealloc", "MemFree",
  # Pointer-heavy functions that need more complex manual handling
  "SetWindowIcons",
  "LoadRandomSequence", "UnloadRandomSequence",
  "LoadFileData", "UnloadFileData", "SaveFileData",
  "ExportDataAsCode",
  "LoadImageSvg", "LoadImageAnimFromMemory", "LoadImageFromMemory",
  "GetImagePalette",
  "LoadFontFromMemory", "LoadFontData", "GenImageFontAtlas", "UnloadFontData",
  "TextFormat", "TextJoin", "TextSplit", "TextAppend",
  "LoadWaveFromMemory", "LoadMusicStreamFromMemory",
  "LoadDroppedFiles", "UnloadDroppedFiles",
  "LoadDirectoryFiles", "LoadDirectoryFilesEx", "UnloadDirectoryFiles",
  "LoadAutomationEventList", "UnloadAutomationEventList",
  "ExportAutomationEventList", "SetAutomationEventList",
  "PlayAutomationEvent",
  "EncodeDataBase64", "DecodeDataBase64",
  "ComputeCRC32", "ComputeMD5", "ComputeSHA1", "ComputeSHA256",
  "LoadUTF8", "LoadCodepoints", "UnloadCodepoints",
  "GetCodepoint", "GetCodepointNext", "GetCodepointPrevious",
  "CodepointToUTF8",
  "DrawTextCodepoints",
  "UpdateMeshBuffer",
  "LoadModelAnimations", "UnloadModelAnimations",
  "UpdateModelAnimationBones",
  # Manually handled in R/extra.R: arguments that are lists of points or a kernel
  "ImageKernelConvolution",
  "ImageDrawLineStrip", "ImageDrawTriangleFan", "ImageDrawTriangleStrip",
  # Does nothing yet in Raylib 6.2 (its body is only a TODO)
  "ImageDrawTextPro",
  "LoadWaveSamples", "UnloadWaveSamples",
  "GetWindowHandle",
  "DrawModelPoints",
  # Functions taking non-const char * (need mutable strings)
  "UnloadFileText", "UnloadUTF8", "TextCopy", "TextAppend",
  # Functions whose arguments cannot be created from R: model animations
  # come from LoadModelAnimations() and VR configs from a VrDeviceInfo,
  # neither of which is wrapped
  "UpdateModelAnimation", "UpdateModelAnimationEx", "IsModelAnimationValid",
  "LoadVrStereoConfig", "UnloadVrStereoConfig", "BeginVrStereoMode", "EndVrStereoMode",
  # Recording writes to the event list set with SetAutomationEventList(),
  # which is not wrapped, so recording would dereference a NULL pointer
  "StartAutomationEventRecording", "StopAutomationEventRecording",
  "SetAutomationEventBaseFrame"
)

# String parameters where Raylib treats NULL as "use the default". R passes
# "" for these, which is converted to nullptr before calling Raylib.
null_if_empty_params <- list(
  LoadShader = c("vsFileName", "fsFileName"),
  LoadShaderFromMemory = c("vsCode", "fsCode")
)

# Structs to wrap (with field access). Excludes Vector2/3/4 and Matrix which
# are handled as plain R vectors/matrices.
wrapped_structs <- c(
  "Color", "Rectangle", "Image", "Texture", "RenderTexture",
  "NPatchInfo", "GlyphInfo", "Font", "Camera3D", "Camera2D",
  "Mesh", "Shader", "MaterialMap", "Material", "Transform",
  "BoneInfo", "Model", "ModelAnimation", "Ray", "RayCollision",
  "BoundingBox", "Wave", "AudioStream", "Sound", "Music",
  "VrDeviceInfo", "VrStereoConfig"
)

# Structs that are opaque (wrapped as XPtr but no field access from R)
opaque_structs <- c(
  "Image", "Font", "Mesh", "Shader", "Material", "Model",
  "ModelAnimation", "Wave", "AudioStream", "Sound", "Music",
  "VrDeviceInfo", "VrStereoConfig", "BoneInfo"
)

# Module classification for splitting generated C++ files
module_map <- list(
  core    = c("Init", "Window", "Close", "IsWindow", "Toggle", "Set.*Window",
              "Get.*Window", "GetScreen", "GetRender", "GetMonitor",
              "GetClipboard", "SetClipboard", "ShowCursor", "HideCursor",
              "IsCursor", "Enable", "Disable", "Clear.*Background",
              "BeginDrawing", "EndDrawing", "BeginMode", "EndMode",
              "BeginBlend", "EndBlend", "BeginScissor", "EndScissor",
              "GetCamera", "GetWorld", "SetTarget", "GetFPS", "GetFrame",
              "GetTime", "GetRandom", "SetRandom", "TakeScreenshot",
              "SetTraceLog", "OpenURL", "SetConfigFlags",
              "IsKey", "GetKey", "SetExitKey", "GetChar",
              "IsGamepad", "GetGamepad", "SetGamepad",
              "IsMouse", "GetMouse", "SetMouse",
              "GetTouch", "IsGesture", "GetGesture",
              "SetCamera", "WaitTime",
              "File", "Directory", "IsFile", "GetFile", "GetPrev",
              "GetWorking", "GetApp", "Change", "IsPath",
              "SaveStorage", "LoadStorage",
              "CompressData", "DecompressData",
              "Automation", "UnloadFile", "MakeDirectory",
              "LoadFile", "SaveFile",
              "GetShader", "SetShaderValue", "LoadShader", "UnloadShader",
              "BeginShader", "EndShader", "IsShader"),
  shapes  = c("SetShapes", "DrawPixel", "DrawLine", "DrawCircle",
              "DrawEllipse", "DrawRing", "DrawRectangle", "DrawRounded",
              "DrawTriangle", "DrawPoly", "DrawSpline", "GetSpline",
              "CheckCollision", "GetCollision"),
  textures= c("LoadImage", "UnloadImage", "ExportImage", "IsImage",
              "GenImage", "ImageCopy", "ImageFrom", "ImageTo",
              "ImageFormat", "ImageCrop", "ImageBlur", "ImageAlpha", "ImageResize", "ImageFlip",
              "ImageRotate", "ImageColor", "ImageMipmaps", "ImageDither",
              "ImageClear", "ImageDraw", "GetImage", "ImageBorder",
              "LoadTexture", "UnloadTexture", "IsTexture", "UpdateTexture",
              "SetTexture", "GenTexture",
              "LoadRenderTexture", "UnloadRenderTexture", "IsRenderTexture",
              "BeginTexture", "EndTexture",
              "Color"),
  text    = c("GetFont", "LoadFont", "UnloadFont", "IsFont",
              "DrawText", "MeasureText", "DrawFPS",
              "Text", "GetGlyph", "GetCodepoint", "UnloadUTF8"),
  models  = c("DrawLine3D", "DrawPoint3D", "DrawCircle3D",
              "DrawTriangle3D", "DrawCube", "DrawSphere",
              "DrawCylinder", "DrawCapsule", "DrawPlane", "DrawGrid",
              "DrawRay", "DrawBillboard",
              "LoadModel", "UnloadModel", "IsModel",
              "GetModel", "SetModel",
              "DrawModel", "DrawMesh",
              "GenMesh", "ExportMesh", "GetMeshBounding",
              "LoadMaterial", "UnloadMaterial", "IsMaterial",
              "GetRayCollision"),
  audio   = c("InitAudio", "CloseAudio", "IsAudio",
              "LoadWave", "UnloadWave", "IsWave", "ExportWave",
              "LoadSound", "UnloadSound", "IsSound", "UpdateSound",
              "PlaySound", "StopSound", "PauseSound", "ResumeSound",
              "SetSound", "GetSound",
              "LoadMusic", "UnloadMusic", "IsMusic", "UpdateMusic",
              "PlayMusic", "StopMusic", "PauseMusic", "ResumeMusic",
              "SetMusic", "GetMusic", "SeekMusic",
              "LoadAudio", "UnloadAudio", "UpdateAudio",
              "PlayAudio", "StopAudio", "PauseAudio", "ResumeAudio",
              "SetAudio", "GetAudio", "IsAudioStream",
              "SetMaster", "GetMaster")
)


format_roxygen_call <- function(func_name, args, prefix = "", suffix = "") {
  single <- paste0(prefix, func_name, "(", paste(args, collapse = ", "), ")", suffix)
  if (nchar(paste0("#' ", single)) <= 100) {
    return(paste0("#' ", single))
  }
  indent <- paste0(strrep(" ", nchar(prefix) + 2))
  out <- paste0("#' ", prefix, func_name, "(")
  for (i in seq_along(args)) {
    sep <- if (i < length(args)) "," else ""
    out <- c(out, paste0("#'   ", indent, args[i], sep))
  }
  c(out, paste0("#' ", indent, ")", suffix))
}

# --- Helper functions --------------------------------------------------------

pascal_to_snake <- function(x) {
  x <- gsub("FPS", "Fps", x)
  x <- gsub("([a-z0-9])([A-Z])", "\\1_\\2", x)
  x <- gsub("([A-Z]+)([A-Z][a-z])", "\\1_\\2", x)
  x <- gsub("(\\d)_D$", "_\\1d", x)
  x <- gsub("(\\d)D$", "_\\1d", x)
  tolower(x)
}

field_to_snake <- function(x) {
  pascal_to_snake(x)
}

classify_function <- function(name) {
  for (mod in names(module_map)) {
    for (pat in module_map[[mod]]) {
      if (grepl(paste0("^", pat), name)) return(mod)
    }
  }
  "core"
}

get_cpp_type <- function(c_type) {
  if (c_type %in% names(type_map)) return(type_map[[c_type]]$cpp)
  if (c_type == "long") return("long")
  if (c_type == "Texture2D") return("Texture2D")
  if (c_type == "RenderTexture2D") return("RenderTexture2D")
  c_type
}

can_wrap_param <- function(c_type) {
  c_type %in% names(type_map)
}

can_wrap_return <- function(c_type) {
  c_type %in% names(return_map) || c_type == "long"
}

can_wrap_function <- function(func_row) {
  if (func_row$name %in% skip_functions) return(FALSE)
  if (!can_wrap_return(func_row$returnType)) return(FALSE)
  params <- func_row$params[[1]]
  if (is.null(params) || nrow(params) == 0) return(TRUE)
  all(sapply(params$type, can_wrap_param))
}

get_r_class_name <- function(struct_name) {
  # Transform would otherwise mask base::transform() and share its S3 class
  # with scales' "transform" objects, which breaks ggplot2 scale transformations
  if (struct_name == "Transform") return("raylib_transform")
  pascal_to_snake(struct_name)
}

# --- Window guard -------------------------------------------------------------

# Raylib, raygui, and rlgl functions that need an open window (an OpenGL
# context or a GLFW window). Called without one, they crash R, so their
# wrappers call raylibr_require_window() first (see src/raylibr.h). Checked
# against calling every wrapped function without a window: all that crashed
# match these patterns. Audio functions need an audio device instead.
needs_window <- function(cname) {
  patterns <- c(
    "^Draw", "^(Begin|End)[A-Z]", "^ClearBackground$", "^CloseWindow$",
    "^SwapScreenBuffer$", "^PollInputEvents$",
    # WaitTime() busy-waits on the timer that InitWindow() starts, so without
    # a window it never returns
    "^WaitTime$",
    # GetFPS() reads the timer and GetKeyName() asks GLFW, which only works
    # once InitWindow() has initialized GLFW
    "^GetFPS$", "^GetKeyName$",
    "^(Maximize|Minimize|Restore)Window$", "^SetWindow", "^Toggle(Fullscreen|BorderlessWindowed)$",
    "^(Show|Hide|Enable|Disable)Cursor$", "^SetMouse(Position|Cursor)$",
    "^(Load|Unload|Update)Texture", "^(Load|Unload)RenderTexture", "^SetTexture(Filter|Wrap)$",
    "^GenTextureMipmaps$", "^LoadImageFrom(Screen|Texture)$",
    "^(Load|Unload)Shader", "^SetShaderValue", "^GetShaderLocation",
    "^GenMesh", "^UploadMesh$", "^UnloadMesh$", "^(Load|Unload)Model", "^LoadMaterialDefault$",
    "^UnloadMaterial$", "^(Load|Unload)Font", "^ExportFontAsCode$", "^GetGlyph", "^ImageText", "^ImageDrawText",
    "^(Load|Unload)VrStereoConfig$",
    "^rl(?!(GetVersion|GetPixelFormatName|GetCullDistanceNear|GetCullDistanceFar)$)",
    "^Gui(?!(Enable|Disable|Lock|Unlock|IsLocked|SetAlpha|SetState|GetState|SetFont|GetFont|SetStyle|GetStyle|LoadStyle|EnableTooltip|DisableTooltip|SetTooltip|IconText|SetIconScale|GetIcons|LoadIcons))"
  )
  any(vapply(patterns, grepl, logical(1), x = cname, perl = TRUE))
}

# Extra C++ to run after calling a Raylib function in its wrapper
post_call_cpp <- list(
  # raygui keeps the font of the previous window, whose texture and glyph
  # data are freed by CloseWindow(), so text disappears or R crashes
  InitWindow = "  GuiSetFont(GetFontDefault());"
)

# Functions that change an image in place take an `Image *`. Their wrappers get
# the image with raylibr_image_ptr(), check that the numbers are in range, and run
# the C++ below, because Raylib doesn't check everything that would make it
# access memory outside the image. The checks are in src/image_checks.cpp.
image_checks <- list(
  ImageFormat       = "  raylibr_check_format(image_ptr, new_format);",
  ImageCrop         = "  crop = raylibr_check_crop(image_ptr, crop);",
  ImageBlurGaussian = "  raylibr_check_blur(image_ptr, blur_size);",
  ImageDither       = "  raylibr_check_dither(r_bpp, g_bpp, b_bpp, a_bpp);",
  ImageToPOT        = "  raylibr_check_pot(image_ptr);",
  ImageRotate       = "  raylibr_check_rotate(image_ptr);",
  ImageMipmaps      = "  raylibr_check_mipmaps(image_ptr);",
  ImageResize       = "  raylibr_check_size(image_ptr, new_width, new_height);",
  ImageResizeNN     = "  raylibr_check_size(image_ptr, new_width, new_height);",
  ImageResizeCanvas = "  raylibr_check_canvas(image_ptr, new_width, new_height, offset_x, offset_y);",
  ImageDrawText     = "  if (font_size < 1) stop(\"`font_size` must be at least 1.\");",
  ImageDrawTextEx   = "  raylibr_check_text(font, text, font_size, spacing);",
  # Doesn't change an image, but draws the text the same way
  ImageTextEx       = "  raylibr_check_text(font, text, font_size, spacing);",
  ImageDrawImage    = c(
    "  Rectangle src_rec = {0, 0, (float)src.width, (float)src.height};",
    "  Rectangle dst_rec = {(float)pos_x, (float)pos_y, src_rec.width, src_rec.height};",
    "  if (!raylibr_image_visible(dst_ptr, src, src_rec, dst_rec)) return;"
  ),
  ImageDrawImageRec = c(
    "  Rectangle dst_rec = {position.x, position.y, src_rec.width, src_rec.height};",
    "  if (!raylibr_image_visible(dst_ptr, src, src_rec, dst_rec)) return;"
  ),
  ImageDrawImagePro = "  if (!raylibr_image_visible(dst_ptr, src, src_rec, dst_rec)) return;"
)
keeps_mipmaps <- c("ImageFormat", "ImageMipmaps")
changes_size <- c("ImageToPOT", "ImageCrop", "ImageAlphaCrop", "ImageResize", "ImageResizeNN",
                  "ImageResizeCanvas", "ImageRotate", "ImageRotateCW", "ImageRotateCCW")

changes_image <- function(params) {
  !is.null(params) && "Image *" %in% params$type
}

image_check_lines <- function(name, params) {
  if (!changes_image(params)) return(image_checks[[name]])
  arg <- field_to_snake(params$name)
  is_ptr <- params$type == "Image *"
  is_image <- params$type == "Image"
  is_num <- params$type %in% c("int", "float", "Vector2", "Rectangle")
  c(
    paste0("  Image *", arg[is_ptr], "_ptr = raylibr_image_ptr(", arg[is_ptr], ', "', arg[is_ptr], '"',
           if (name %in% keeps_mipmaps) ", true", ");"),
    if (any(is_image)) c(
      paste0("  raylibr_check_image(", arg[is_image], ', "', arg[is_image], '");'),
      paste0("  ", arg[is_image], ".mipmaps = 1;")
    ),
    if (any(is_num)) paste0("  raylibr_check_number(", arg[is_num], ', "', arg[is_num], '");'),
    image_checks[[name]],
    if (name %in% changes_size) paste0("  raylibr_drop_display_size(", arg[is_ptr], ");")
  )
}

# Extra information for the help pages of some functions
function_details <- list(
  ImageFormat = paste(
    "The formats are: 1 (gray), 2 (gray and alpha), 3 (R5G6B5), 4 (R8G8B8),",
    "5 (R5G5B5A1), 6 (R4G4B4A4), 7 (R8G8B8A8, the format of generated images),",
    "8 (R32), 9 (R32G32B32), 10 (R32G32B32A32), 11 (R16), 12 (R16G16B16) and",
    "13 (R16G16B16A16)."
  ),
  ImageDither = paste(
    "The numbers of bits per channel must be 5, 6, 5 and 0, or 5, 5, 5 and 1,",
    "or 4, 4, 4 and 4."
  ),
  ImageDrawImagePro = paste(
    "Raylib 6.2 ignores `origin` and `rotation`. Use [image_draw_image_ex()] to",
    "draw a rotated image."
  )
)

# Raylib functions that return a newly allocated string. Rcpp copies it into an
# R string, so the wrapper frees the original.
returns_allocated_string <- c(
  "LoadFileText", "TextReplaceAlloc", "TextReplaceBetweenAlloc", "TextInsertAlloc"
)

# Raylib functions that return 0 on success, but whose wrapper returns a logical.
# ChangeDirectory() returned a bool before Raylib 6.2.
returns_true_on_success <- c("ChangeDirectory")

# Whether a function's generated example can run anywhere, including on CRAN:
# it needs no window, has no side effects (files, audio devices, global
# settings that would affect later examples, network, clipboard), and its
# example arguments can be created without a window.
runs_without_window <- function(cname, param_types = character(0)) {
  side_effects <- c(
    "^(Load|Unload|Export|Save)", "File", "Directory", "Path",
    "Audio", "Sound", "Music", "Wave", "MasterVolume", "Monitor",
    "^Set(ConfigFlags|TraceLog|TargetFPS|ExitKey|Window|Mouse|Gestures|Gamepad|Clipboard|Shapes)",
    "^(Init|Close|Wait|Take|Open|Get)(Window|Time|Screenshot|URL|Clipboard)",
    "AutomationEvent", "^Gui(LoadStyle|LoadIcons|SetFont)", "^GuiSet(State|Alpha)$",
    "^Gui(Lock|Unlock|Enable|Disable)$", "^GuiEnableTooltip$", "^GuiDisableTooltip$", "^GuiSetTooltip$",
    "^rl(Set|Load|Unload|Enable|Disable)"
  )
  window_objects <- c("Mesh", "Model", "ModelAnimation", "Material", "Shader", "RenderTexture",
                      "RenderTexture2D", "Sound", "Music", "Wave", "AudioStream",
                      "VrDeviceInfo", "VrStereoConfig")
  !needs_window(cname) &&
    !any(vapply(side_effects, grepl, logical(1), x = cname, perl = TRUE)) &&
    !any(param_types %in% window_objects) &&
    !any(grepl("\\*", param_types))
}

# Integer arguments that Raylib divides by. Zero would crash R on most CPUs
# (integer division by zero traps), so the R wrappers require positive values.
positive_params <- list(
  GenImageChecked = c("checksX", "checksY")
)

# C++ line that guards a wrapper, or NULL if the function needs no window
window_guard <- function(cname, rname) {
  if (needs_window(cname)) paste0('  raylibr_require_window("', rname, '");') else NULL
}

# --- Vectorization helpers ----------------------------------------------------

is_vectorizable <- function(func_row) {
  grepl("^(Image)?Draw", func_row$name)
}

get_vec_cpp_type <- function(c_type) {
  switch(c_type,
    "int" =, "unsigned int" =, "float" =, "double" =, "unsigned char" = "NumericVector",
    "bool" = "LogicalVector",
    "const char *" =, "char *" = "CharacterVector",
    "Vector2" =, "Vector3" =, "Vector4" =, "Quaternion" = "NumericMatrix",
    "List"
  )
}

get_vec_index_expr <- function(c_type, name) {
  switch(c_type,
    "int" = paste0("(int)", name, "[i]"),
    "unsigned int" = paste0("(unsigned int)", name, "[i]"),
    "float" = paste0("(float)", name, "[i]"),
    "double" = paste0("(double)", name, "[i]"),
    "unsigned char" = paste0("(unsigned char)", name, "[i]"),
    "bool" = paste0("(bool)", name, "[i]"),
    "const char *" =, "char *" = paste0("Rcpp::as<std::string>(", name, "[i]).c_str()"),
    "Vector2" = paste0("Vector2{as<float>(wrap(", name, "(i,0))), as<float>(wrap(", name, "(i,1)))}"),
    "Vector3" = paste0("Vector3{as<float>(wrap(", name, "(i,0))), as<float>(wrap(", name, "(i,1))), as<float>(wrap(", name, "(i,2)))}"),
    "Vector4" =, "Quaternion" = paste0("Vector4{as<float>(wrap(", name, "(i,0))), as<float>(wrap(", name, "(i,1))), as<float>(wrap(", name, "(i,2))), as<float>(wrap(", name, "(i,3)))}"),
    "Color" = paste0("as<Color>(", name, "[i])"),
    {
      cpp_t <- get_cpp_type(c_type)
      paste0("as<", cpp_t, ">(", name, "[i])")
    }
  )
}

get_r_len_expr <- function(c_type, name) {
  switch(c_type,
    "int" =, "unsigned int" =, "float" =, "double" =,
    "bool" =, "unsigned char" =, "const char *" =, "char *" =
      paste0("length(", name, ")"),
    "Vector2" =, "Vector3" =, "Vector4" =, "Quaternion" =
      paste0(".vec_len(", name, ")"),
    "Color" = paste0(".color_len(", name, ")"),
    paste0(".struct_len(", name, ")")
  )
}

get_r_recycle_expr <- function(c_type, name) {
  switch(c_type,
    "int" =, "unsigned int" =, "float" =, "double" =,
    "bool" =, "unsigned char" =, "const char *" =, "char *" =
      paste0("rep(", name, ", length.out = n)"),
    "Vector2" = paste0(".vec_recycle(", name, ", n, 2)"),
    "Vector3" = paste0(".vec_recycle(", name, ", n, 3)"),
    "Vector4" =, "Quaternion" = paste0(".vec_recycle(", name, ", n, 4)"),
    "Color" = paste0(".color_recycle(", name, ", n)"),
    paste0(".struct_recycle(", name, ", n)")
  )
}

build_original_c_sig <- function(func_row) {
  paste0(func_row$returnType, " ", func_row$name, "(", func_row$c_params, ");")
}

# Families (the "See also" lists in the help pages) are the sections of the
# reference page in _pkgdown.yml, so each topic belongs to exactly one, and
# rlgl topics get none.
#
# The lists are shown in HTML and text help and on the website, but not in
# the PDF manual. Lists of long function names make LaTeX report thousands
# of overfull lines, and R's Rd2pdf passes all of texi2dvi's output to one
# message() call, which overflowed the C stack on CRAN's Debian check. So
# instead of roxygen's @family, each block has
# `@eval .family_seealso("<topic>")`, which adds
# `@seealso \ifelse{latex}{<short note>}{<list>}`; R/families.R (written at
# the end of this script) holds the lists.
reference_sections <- yaml::read_yaml("_pkgdown.yml")$reference
no_family_sections <- "rlgl (low-level OpenGL)"

# Does `topic` match one pkgdown contents entry: a name or starts_with("x")?
reference_entry_matches <- function(entry, topic) {
  m <- regmatches(entry, regexec('^starts_with\\("([^"]*)"\\)$', entry))[[1]]
  if (length(m)) startsWith(topic, m[2]) else identical(entry, topic)
}

# The title of the first reference section containing `topic`, following
# pkgdown's rules: entries are applied in order, and "-entry" removes topics
# selected by earlier entries.
reference_section <- function(topic) {
  for (section in reference_sections) {
    selected <- FALSE
    for (entry in unlist(section$contents)) {
      if (startsWith(entry, "-")) {
        if (reference_entry_matches(substring(entry, 2), topic)) selected <- FALSE
      } else if (reference_entry_matches(entry, topic)) {
        selected <- TRUE
      }
    }
    if (selected) return(section$title)
  }
  NA_character_
}

# The section of `topic`, or an error if _pkgdown.yml doesn't list it.
topic_section <- function(topic) {
  section <- reference_section(topic)
  if (is.na(section)) stop("Topic `", topic, "` is in no reference section of _pkgdown.yml")
  section
}

# The roxygen lines that add the family list to the help page of `topic`, or
# nothing for topics without a family.
family_lines <- function(topic) {
  if (topic_section(topic) %in% no_family_sections) return(character(0))
  c(paste0("#' @eval .family_seealso(\"", topic, "\")"), "#'")
}

# The help topics with their sections, read from the roxygen blocks in R/
# (without loading the package): every exported block with a title or an
# @rdname documents a topic. Run after all R files have been written.
collect_topics <- function() {
  blocks <- roxygen2::parse_package(".", env = NULL)
  rows <- lapply(blocks, function(b) {
    if (!roxygen2::block_has_tags(b, "export")) return(NULL)
    rdname <- roxygen2::block_get_tag_value(b, "rdname")
    if (is.null(rdname) && !roxygen2::block_has_tags(b, "title")) return(NULL)
    call <- b$call
    assigned <- is.call(call) && length(call) == 3 && as.character(call[[1]]) %in% c("<-", "=")
    name <- roxygen2::block_get_tag_value(b, "name")
    topic <- if (!is.null(rdname)) rdname else if (!is.null(name)) name
             else if (assigned) as.character(call[[2]])
    if (is.null(topic)) stop("Can't tell the topic of the block at ", b$file, ":", b$line)
    # Functions are linked as `name()`, like roxygen does
    is_function <- assigned && identical(as.character(call[[2]]), topic) &&
      is.call(call[[3]]) && identical(call[[3]][[1]], as.name("function"))
    data.frame(topic = topic, is_function = is_function)
  })
  d <- do.call(rbind, rows)
  d <- d[order(d$topic, !d$is_function), ]
  d <- d[!duplicated(d$topic), ]
  d$section <- vapply(d$topic, topic_section, "")
  d[!d$section %in% no_family_sections, ]
}

write_families_r <- function(path = "R/families.R") {
  d <- collect_topics()
  d <- d[order(d$topic, method = "radix"), ]
  links <- paste0("\\code{\\link{", d$topic, "}", ifelse(d$is_function, "()", ""), "}")
  sections <- split(setNames(links, d$topic), d$section)
  sections <- sections[order(names(sections), method = "radix")]
  # An R string literal: backslashes escaped, and non-ASCII characters (the
  # em dashes in section titles) as \u escapes, since R code must be ASCII
  r_string <- function(x) {
    vapply(gsub("\\\\", "\\\\\\\\", x), function(s) {
      cp <- utf8ToInt(s)
      chars <- ifelse(cp > 127, sprintf("\\u%04x", cp), intToUtf8(cp, multiple = TRUE))
      paste0('"', paste(chars, collapse = ""), '"')
    }, "", USE.NAMES = FALSE)
  }
  entry <- function(s) {
    paste0("  ", r_string(s), " = c(\n",
           paste0("    ", r_string(names(sections[[s]])), " = ",
                  r_string(sections[[s]]), collapse = ",\n"),
           "\n  )")
  }
  lines <- c(
    "# Do not edit by hand. Written by data-raw/generate.R from the reference",
    "# sections in _pkgdown.yml.",
    "",
    "# The links shown under \"See also\" on each help page: the other topics in",
    "# the same reference section, by section.",
    ".family_links <- list(",
    paste(vapply(names(sections), entry, ""), collapse = ",\n"),
    ")",
    "",
    "# Used by roxygen through `@eval .family_seealso(\"<topic>\")`. The PDF",
    "# manual gets a short note instead of the list: these lists of long",
    "# function names made LaTeX's output too large for R CMD check.",
    ".family_seealso <- function(topic) {",
    "  for (section in names(.family_links)) {",
    "    links <- .family_links[[section]]",
    "    if (topic %in% names(links)) {",
    "      others <- links[names(links) != topic]",
    "      if (!length(others)) return(character())",
    "      note <- paste0(\"The other topics in the \", section, \" section are listed \",",
    "                     \"in the HTML help and at \",",
    "                     \"\\\\url{https://raylibr.jeroenjanssens.com/reference/}.\")",
    "      return(paste0(\"@seealso \\\\ifelse{latex}{\", note, \"}{Other \", section, \":\\n\",",
    "                    paste(others, collapse = \",\\n\"), \"\\n}\"))",
    "    }",
    "  }",
    "  stop(\"No family for topic `\", topic, \"`\")",
    "}"
  )
  writeLines(lines, path)
  cat(sprintf("  Wrote %s (%d topics in %d families)\n", path, nrow(d), length(sections)))
}


# --- Generate C++ struct bindings --------------------------------------------

generate_struct_cpp <- function(struct_row) {
  name <- struct_row$name
  fields <- struct_row$fields[[1]]
  snake <- get_r_class_name(name)
  cpp_name <- if (name == "Texture") "Texture2D"
              else if (name == "RenderTexture") "RenderTexture2D"
              else name
  lines <- character(0)

  # Comment with original struct definition
  lines <- c(lines, "////////////////////////////////////////////////////////////////////////////////")
  lines <- c(lines, paste0("// typedef struct ", name, " {"))
  for (i in seq_len(nrow(fields))) {
    lines <- c(lines, paste0("//     ", fields$type[i], " ", fields$name[i],
                              ";", if (nzchar(fields$description[i]))
                                paste0("    // ", fields$description[i]) else ""))
  }
  lines <- c(lines, paste0("// } ", name, ";"))
  lines <- c(lines, "////////////////////////////////////////////////////////////////////////////////")
  lines <- c(lines, "")

  # Rcpp::as and Rcpp::wrap specializations
  # Color has special handling in types.cpp (supports R color names, hex, lists)
  if (name != "Color") {
    lines <- c(lines, "namespace Rcpp {")
    lines <- c(lines, "")
    lines <- c(lines, paste0("  template <> ", cpp_name, " as(SEXP x) {"))
    lines <- c(lines, paste0("    return *XPtr<", cpp_name, ">(x);"))
    lines <- c(lines, "  };")
    lines <- c(lines, "  ")
    lines <- c(lines, paste0("  template <> SEXP wrap(const ", cpp_name, "& x) {"))
    lines <- c(lines, paste0("    ", cpp_name, " *ptr = new ", cpp_name, ";"))
    lines <- c(lines, "    (*ptr) = x;")
    lines <- c(lines, paste0("    XPtr<", cpp_name, ">xptr = XPtr<", cpp_name, ">(ptr, true);"))
    lines <- c(lines, paste0('    xptr.attr("class") = "', snake, '";'))
    lines <- c(lines, "    return xptr;")
    lines <- c(lines, "  };")
    lines <- c(lines, "  ")
    lines <- c(lines, "}")
    lines <- c(lines, "")
  }

  # Constructor and field accessors (only for non-opaque structs)
  if (!(name %in% opaque_structs)) {
    wrappable_fields <- fields[sapply(fields$type, can_wrap_param), , drop = FALSE]
    if (nrow(wrappable_fields) > 0) {
      # Constructor
      ctor_params <- paste(sapply(wrappable_fields$type, get_cpp_type),
                          field_to_snake(wrappable_fields$name), collapse = ", ")
      lines <- c(lines, "// [[Rcpp::export]]")
      lines <- c(lines, paste0(cpp_name, " ", snake, "_(", ctor_params, ") {"))
      lines <- c(lines, paste0("  ", cpp_name, " obj = {};"))
      for (i in seq_len(nrow(wrappable_fields))) {
        lines <- c(lines, paste0("  obj.", wrappable_fields$name[i], " = ",
                                  field_to_snake(wrappable_fields$name[i]), ";"))
      }
      lines <- c(lines, "  return obj;")
      lines <- c(lines, "}")
      lines <- c(lines, "")

      # Getters and setters for each field
      for (i in seq_len(nrow(wrappable_fields))) {
        fname <- wrappable_fields$name[i]
        ftype <- wrappable_fields$type[i]
        fsnake <- field_to_snake(fname)
        cpp_ftype <- get_cpp_type(ftype)

        # Getter
        lines <- c(lines, "// [[Rcpp::export]]")
        lines <- c(lines, paste0(cpp_ftype, " ", snake, "_get_", fsnake, "_(", cpp_name, " obj) {"))
        lines <- c(lines, paste0("  return obj.", fname, ";"))
        lines <- c(lines, "}")
        lines <- c(lines, "")

        # Setter
        lines <- c(lines, "// [[Rcpp::export]]")
        lines <- c(lines, paste0(cpp_name, " ", snake, "_set_", fsnake, "_(", cpp_name, " obj, ", cpp_ftype, " ", fsnake, ") {"))
        lines <- c(lines, paste0("  obj.", fname, " = ", fsnake, ";"))
        lines <- c(lines, "  return obj;")
        lines <- c(lines, "}")
        lines <- c(lines, "")
      }
    }
  }

  paste(lines, collapse = "\n")
}


# --- Generate C++ function wrappers ------------------------------------------

generate_function_cpp <- function(func_row) {
  name <- func_row$name
  snake <- pascal_to_snake(name)
  ret_type <- func_row$returnType
  params <- func_row$params[[1]]

  cpp_ret <- get_cpp_type(ret_type)

  if (is.null(params) || nrow(params) == 0) {
    param_str <- ""
    call_str <- ""
  } else {
    cpp_types <- sapply(params$type, get_cpp_type)
    param_names <- field_to_snake(params$name)
    param_str <- paste(cpp_types, param_names, collapse = ", ")
    call_args <- param_names
    nullable <- params$name %in% null_if_empty_params[[name]]
    is_ptr <- params$type == "Image *"
    call_args[is_ptr] <- paste0(param_names[is_ptr], "_ptr")
    call_args[nullable] <- sprintf("(%s[0] ? %s : nullptr)", param_names[nullable], param_names[nullable])
    call_str <- paste(in_c_order(call_args, params), collapse = ", ")
  }

  allocated_string <- name %in% returns_allocated_string
  if (allocated_string) cpp_ret <- "SEXP"
  true_on_success <- name %in% returns_true_on_success
  if (true_on_success) cpp_ret <- "bool"

  lines <- c(
    "// [[Rcpp::export]]",
    paste0(cpp_ret, " ", snake, "_(", param_str, ") {"),
    window_guard(name, snake),
    image_check_lines(name, params),
    if (allocated_string) {
      c(
        paste0("  char *text_ptr = ", name, "(", call_str, ");"),
        "  SEXP result = PROTECT(Rcpp::wrap((const char *)text_ptr));  // NULL if there is no text",
        "  MemFree(text_ptr);",
        "  UNPROTECT(1);",
        "  return result;"
      )
    } else if (true_on_success) {
      paste0("  return ", name, "(", call_str, ") == 0;")
    } else if (is.null(post_call_cpp[[name]])) {
      paste0("  return ", name, "(", call_str, ");")
    } else {
      c(paste0("  ", name, "(", call_str, ");"), post_call_cpp[[name]])
    },
    "}"
  )

  paste(lines, collapse = "\n")
}


# --- Generate C++ vectorized function wrappers --------------------------------

generate_function_cpp_vectorized <- function(func_row) {
  name <- func_row$name
  snake <- pascal_to_snake(name)
  params <- func_row$params[[1]]

  if (is.null(params) || nrow(params) == 0) return(NULL)

  param_names <- field_to_snake(params$name)
  vec_types <- sapply(params$type, get_vec_cpp_type)
  param_str <- paste(vec_types, param_names, collapse = ", ")

  # The functions that draw on an image draw everything on the same one
  is_ptr <- params$type == "Image *"
  vec_types[is_ptr] <- "SEXP"
  param_str <- paste(vec_types, param_names, collapse = ", ")
  first <- which(!is_ptr & params$type != "Image")[1]
  first_type <- params$type[first]
  if (first_type %in% c("Vector2", "Vector3", "Vector4", "Quaternion")) {
    loop_bound <- paste0(param_names[first], ".nrow()")
  } else {
    loop_bound <- paste0(param_names[first], ".length()")
  }

  call_args <- sapply(seq_len(nrow(params)), function(i) {
    if (is_ptr[i]) {
      param_names[i]
    } else if (any(is_ptr) && params$type[i] == "int") {
      paste0("raylibr_as_int(", param_names[i], '[i], "', param_names[i], '")')
    } else {
      get_vec_index_expr(params$type[i], param_names[i])
    }
  })
  # For an image, call the wrapper, which has the checks
  call_name <- if (any(is_ptr)) paste0(snake, "_") else name
  if (!any(is_ptr)) call_args <- in_c_order(call_args, params)
  call_str <- paste(call_args, collapse = ", ")

  lines <- c(
    "// [[Rcpp::export]]",
    paste0("void ", snake, "_vectorized_(", param_str, ") {"),
    window_guard(name, snake),
    paste0("  for (int i = 0; i < ", loop_bound, "; i++) {"),
    paste0("    ", call_name, "(", call_str, ");"),
    "  }",
    "}"
  )

  paste(lines, collapse = "\n")
}


# --- Generate R function wrappers --------------------------------------------

# The check of the image in the vectorized part of a function that draws on it
image_param_check <- function(params, param_names) {
  p <- param_names[params$type == "Image *"]
  paste0("    if (!is_image(", p, ")) abort(paste0('`", p, "` must be an image, not ', friendly_typeof(", p,
         "), '.'), call = NULL)")
}

generate_function_r <- function(func_row) {
  name <- func_row$name
  snake <- pascal_to_snake(name)
  ret_type <- func_row$returnType
  params <- func_row$params[[1]]
  desc <- func_row$description

  lines <- character(0)

  # Roxygen header
  title <- gsub("([a-z])([A-Z])", "\\1 \\2", gsub("^(Get|Set|Is|Draw|Load|Unload|Begin|End|Init|Close|Check|Update|Play|Stop|Pause|Resume|Export|Toggle|Enable|Disable|Clear|Restore|Maximize|Minimize|Show|Hide|Take|Open)", "\\1 ", name))
  title <- paste(toupper(substring(title, 1, 1)), substring(title, 2), sep = "")
  title <- trimws(gsub("  +", " ", title))
  # Use the actual snake_case name as title
  title_words <- strsplit(snake, "_")[[1]]
  title <- paste(toupper(substring(title_words, 1, 1)),
                 substring(title_words, 2), sep = "", collapse = " ")

  lines <- c(lines, paste0("#' ", title))
  lines <- c(lines, "#'")
  lines <- c(lines, paste0("#' ", escape_rd(desc), "."))
  lines <- c(lines, "#'")

  # Params
  if (!is.null(params) && nrow(params) > 0) {
    for (i in seq_len(nrow(params))) {
      ptype <- params$type[i]
      pname_snake <- field_to_snake(params$name[i])
      if (ptype %in% names(type_map)) {
        label <- type_map[[ptype]]$label
      } else {
        label <- paste("A", pascal_to_snake(ptype))
      }
      lines <- c(lines, paste0("#' @param ", pname_snake, " ", label, "."))
    }
  }

  lines <- c(lines, "#'")

  # Return
  lines <- c(lines, return_lines(snake, name, ret_type,
                                 if (is.null(params) || nrow(params) == 0) character(0) else field_to_snake(params$name),
                                 if (changes_image(params)) field_to_snake(params$name[params$type == "Image *"])))

  if (!is.null(function_details[[name]])) {
    lines <- c(lines, paste0("#' @details ", function_details[[name]]), "#'")
  }

  # Note with original C signature
  lines <- c(lines, "#' @note This function has been auto-generated from the following Raylib function definition:")
  lines <- c(lines, "#'")
  lines <- c(lines, "#' ```")
  lines <- c(lines, paste0("#' ", build_original_c_sig(func_row)))
  lines <- c(lines, "#' ```")
  lines <- c(lines, "#'")

  # Family tag
  lines <- c(lines, family_lines(snake))

  # Examples
  param_types <- if (!is.null(params) && nrow(params) > 0) params$type else character(0)
  draw_cat <- classify_draw_example(name, param_types)

  hand_written <- read_example(snake)

  if (!is.null(hand_written)) {
    lines <- c(lines, hand_written)
  } else if (is_safe_example(name) || runs_without_window(name, param_types)) {
    lines <- c(lines, "#' @examples")
    if (is.null(params) || nrow(params) == 0) {
      lines <- c(lines, paste0("#' ", snake, "()"))
    } else {
      example_args <- sapply(seq_len(nrow(params)), function(i) {
        get_example_value(params$type[i], field_to_snake(params$name[i]))
      })
      lines <- c(lines, format_roxygen_call(snake, example_args))
    }
  } else if (draw_cat == "2d") {
    lines <- c(lines, "#' @examplesIf has_display()")
    if (is.null(params) || nrow(params) == 0) {
      lines <- c(lines, paste0("#' raylibr_screenshot(function() ", snake, "())"))
    } else {
      example_args <- sapply(seq_len(nrow(params)), function(i) {
        get_screenshot_example_value(params$type[i], field_to_snake(params$name[i]))
      })
      lines <- c(lines, format_roxygen_call(snake, example_args, prefix = "raylibr_screenshot(function() ", suffix = ")"))
    }
  } else if (draw_cat == "3d") {
    lines <- c(lines, "#' @examplesIf has_display()")
    if (is.null(params) || nrow(params) == 0) {
      lines <- c(lines, paste0("#' raylibr_screenshot_3d(function() ", snake, "())"))
    } else {
      example_args <- sapply(seq_len(nrow(params)), function(i) {
        get_screenshot_example_value_3d(params$type[i], field_to_snake(params$name[i]))
      })
      lines <- c(lines, format_roxygen_call(snake, example_args, prefix = "raylibr_screenshot_3d(function() ", suffix = ")"))
    }
  } else {
    missing_example(snake)
  }
  lines <- c(lines, "#'")
  lines <- c(lines, "#' @export")

  # Function body
  vectorized <- is_vectorizable(func_row)

  if (is.null(params) || nrow(params) == 0) {
    lines <- c(lines, paste0(snake, " <- function() {"))
    lines <- c(lines, paste0("  ", snake, "_()"))
  } else {
    param_names <- field_to_snake(params$name)
    fn_defaults <- function_defaults[[name]]
    func_args <- sapply(param_names, function(p) {
      if (!is.null(fn_defaults[[p]])) paste0(p, " = ", fn_defaults[[p]]) else p
    })
    lines <- c(lines, paste0(snake, " <- function(", paste(func_args, collapse = ", "), ") {"))

    # Vectorized dispatch
    if (vectorized) {
      vec_i <- which(params$type != "Image *")
      len_exprs <- sapply(vec_i, function(i) {
        get_r_len_expr(params$type[i], param_names[i])
      })
      lines <- c(lines, paste0("  lens <- c(", paste(len_exprs, collapse = ", "), ")"))
      lines <- c(lines, "  if (any(lens > 1)) {")
      lines <- c(lines, "    n <- max(lens)")
      if (changes_image(params)) lines <- c(lines, image_param_check(params, param_names))
      for (i in vec_i) {
        recycle <- get_r_recycle_expr(params$type[i], param_names[i])
        lines <- c(lines, paste0("    ", param_names[i], " <- ", recycle))
      }
      call <- paste0(snake, "_vectorized_(", paste(param_names, collapse = ", "), ")")
      lines <- c(lines, if (changes_image(params)) {
        c(paste0("    ", call), paste0("    return(invisible(", param_names[params$type == "Image *"], "))"))
      } else {
        paste0("    return(", call, ")")
      })
      lines <- c(lines, "  }")
    }

    # Validation
    for (i in seq_len(nrow(params))) {
      ptype <- params$type[i]
      pname <- param_names[i]
      if (ptype %in% names(type_map)) {
        check <- type_map[[ptype]]$check
        label <- type_map[[ptype]]$label
        label_lower <- tolower(label)
        lines <- c(lines, paste0("  if (!", check, "(", pname, ")) abort(paste0('`",
                                  pname, "` must be ", label_lower,
                                  ", not ', friendly_typeof(", pname, "), '.'), call = NULL)"))
      }
      if (params$name[i] %in% positive_params[[name]]) {
        lines <- c(lines, paste0("  if (", pname, " <= 0) abort('`", pname, "` must be positive.', call = NULL)"))
      }
    }

    lines <- c(lines, paste0("  ", snake, "_(", paste(param_names, collapse = ", "), ")"))
    if (changes_image(params)) {
      lines <- c(lines, paste0("  invisible(", param_names[params$type == "Image *"], ")"))
    }
  }

  lines <- c(lines, "}")
  lines <- c(lines, "")

  paste(lines, collapse = "\n")
}


# --- Generate R struct class files -------------------------------------------

generate_struct_r <- function(struct_row) {
  name <- struct_row$name
  fields <- struct_row$fields[[1]]
  snake <- get_r_class_name(name)

  opaque_create <- list(
    Image = 'gen_image_color(100, 100, "blue")',
    Font = "get_font_default()",
    Mesh = "gen_mesh_cube(1.0, 1.0, 1.0)",
    Shader = 'load_shader("", "shader.fs")',
    Material = "load_material_default()",
    Model = 'load_model("model.obj")',
    ModelAnimation = NULL,
    Wave = 'load_wave("sound.wav")',
    AudioStream = "load_audio_stream(44100L, 16L, 1L)",
    Sound = 'load_sound("sound.wav")',
    Music = 'load_music_stream("music.mp3")',
    VrDeviceInfo = NULL, VrStereoConfig = NULL, BoneInfo = NULL
  )

  if (name %in% opaque_structs) {
    example_lines <- c(
      "#' @examples",
      paste0("#' is_", snake, '("not a ', snake, '")')
    )

    lines <- c(
      paste0("#' Test if object is a ", snake),
      "#'",
      paste0("#' @param x An object to test."),
      "#'",
      paste0("#' @return `TRUE` if `x` is an object of class `", snake, "`, otherwise `FALSE`."),
      "#'",
      example_lines,
      "#'",
      family_lines(paste0("is_", snake)),
      paste0("#' @export"),
      paste0("is_", snake, " <- function(x) {"),
      paste0('  inherits(x, "', snake, '")'),
      "}"
    )
    return(paste(lines, collapse = "\n"))
  }

  wrappable_fields <- fields[sapply(fields$type, can_wrap_param), , drop = FALSE]
  if (nrow(wrappable_fields) == 0) return(NULL)

  field_snakes <- field_to_snake(wrappable_fields$name)
  lines <- character(0)

  # is_* type predicate
  lines <- c(lines, "# Do not edit by hand.")
  lines <- c(lines, "")
  lines <- c(lines, paste0("#' Test if object is a ", snake))
  lines <- c(lines, "#'")
  lines <- c(lines, "#' @param x An object to test.")
  lines <- c(lines, "#'")
  lines <- c(lines, paste0("#' @return `TRUE` if `x` is an object of class `", snake, "`, otherwise `FALSE`."))
  lines <- c(lines, "#'")
  lines <- c(lines, "#' @examples")
  lines <- c(lines, paste0("#' is_", snake, '("not a ', snake, '")'))
  lines <- c(lines, "#'")
  lines <- c(lines, family_lines(paste0("is_", snake)))
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0("is_", snake, " <- function(x) {"))
  lines <- c(lines, paste0('  inherits(x, "', snake, '")'))
  lines <- c(lines, "}")
  lines <- c(lines, "")

  # Roxygen for constructor
  lines <- c(lines, "")
  lines <- c(lines, paste0("#' ", snake_to_title(snake)))
  lines <- c(lines, "#'")
  lines <- c(lines, paste0("#' Create a new ", snake, " object."))
  lines <- c(lines, "#'")

  for (i in seq_len(nrow(wrappable_fields))) {
    ftype <- wrappable_fields$type[i]
    fname <- field_snakes[i]
    fdesc <- wrappable_fields$description[i]
    label <- if (ftype %in% names(type_map)) type_map[[ftype]]$label else "A value"
    lines <- c(lines, paste0("#' @param ", fname, " ", label, ". ", escape_rd(fdesc), "."))
  }

  lines <- c(lines, "#'")
  lines <- c(lines, paste0("#' @return An object of class `", snake, "`: an external pointer to a raylib `",
                            name, "` struct with the given values. Its fields can be read and changed with `$`, e.g. `x$",
                            field_snakes[1], "`."))
  lines <- c(lines, "#'")
  if (name == "Transform") {
    lines <- c(lines, "#' @details Raylib calls this struct `Transform`. In raylibr it is named")
    lines <- c(lines, "#'   `raylib_transform()` (class `\"raylib_transform\"`) so that it doesn't mask")
    lines <- c(lines, "#'   [base::transform()] or clash with the `\"transform\"` objects from the")
    lines <- c(lines, "#'   scales package, which ggplot2 uses for scale transformations.")
    lines <- c(lines, "#'")
  }
  lines <- c(lines, "#' @note This class has been auto-generated from the following Raylib struct definition:")
  lines <- c(lines, "#'")
  lines <- c(lines, "#' ```")
  lines <- c(lines, paste0("#' typedef struct ", name, " {"))
  for (i in seq_len(nrow(fields))) {
    lines <- c(lines, paste0("#'     ", fields$type[i], " ", fields$name[i],
                              ";", if (nzchar(fields$description[i]))
                                paste0("        // ", fields$description[i]) else ""))
  }
  lines <- c(lines, paste0("#' } ", name, ";"))
  lines <- c(lines, "#' ```")
  lines <- c(lines, "#'")
  lines <- c(lines, paste0("#' @rdname ", snake))
  lines <- c(lines, "#'")
  lines <- c(lines, family_lines(snake))

  # Per-field defaults for specific structs (needed for examples too)
  field_defaults <- list(
    Color = list(a = "255"),
    Camera3D = list(target = "c(0, 0, 0)", up = "c(0, 1, 0)", fovy = "70", projection = "0L"),
    Camera2D = list(rotation = "0", zoom = "1")
  )
  defaults <- field_defaults[[name]]

  # Generate constructor example
  example_args <- character(0)
  for (i in seq_len(nrow(wrappable_fields))) {
    fname <- field_snakes[i]
    ftype <- wrappable_fields$type[i]
    if (!is.null(defaults) && !is.null(defaults[[fname]])) next
    example_args <- c(example_args, get_example_value(ftype, fname))
  }
  var_name <- if (nchar(snake) <= 3) snake else substr(snake, 1, 3)
  ctor_call <- paste0(snake, "(", paste(example_args, collapse = ", "), ")")
  # Pick 1-2 fields to show access
  show_fields <- field_snakes[c(1, min(2, length(field_snakes)))]
  show_fields <- unique(show_fields)
  lines <- c(lines, "#' @examples")
  # Images have to be unloaded, so create them separately
  image_value <- get_example_value("Image")
  has_image <- grepl(image_value, ctor_call, fixed = TRUE)
  if (has_image) {
    lines <- c(lines, paste0("#' img <- ", image_value))
    ctor_call <- sub(image_value, "img", ctor_call, fixed = TRUE)
  }
  lines <- c(lines, paste0("#' ", var_name, " <- ", ctor_call))
  for (sf in show_fields) {
    lines <- c(lines, paste0("#' ", var_name, "$", sf))
  }
  if (has_image) lines <- c(lines, "#' unload_image(img)")
  lines <- c(lines, "#'")
  lines <- c(lines, "#' @export")

  # Per-field defaults for specific structs (reuse)
  field_defaults <- list(
    Color = list(a = "255"),
    Camera3D = list(target = "c(0, 0, 0)", up = "c(0, 1, 0)", fovy = "70", projection = "0L"),
    Camera2D = list(rotation = "0", zoom = "1")
  )
  defaults <- field_defaults[[name]]

  # Constructor function
  ctor_args <- sapply(field_snakes, function(f) {
    if (!is.null(defaults[[f]])) paste0(f, " = ", defaults[[f]]) else f
  })
  lines <- c(lines, paste0(snake, " <- function(", paste(ctor_args, collapse = ", "), ") {"))
  for (i in seq_len(nrow(wrappable_fields))) {
    ftype <- wrappable_fields$type[i]
    fname <- field_snakes[i]
    if (ftype %in% names(type_map)) {
      check <- type_map[[ftype]]$check
      label <- tolower(type_map[[ftype]]$label)
      lines <- c(lines, paste0("  if (!", check, "(", fname, ")) abort(paste0('`",
                                fname, "` must be ", label, ", not ', friendly_typeof(",
                                fname, "), '.'), call = NULL)"))
    }
  }
  lines <- c(lines, paste0("  ", snake, "_(", paste(field_snakes, collapse = ", "), ")"))
  lines <- c(lines, "}")
  lines <- c(lines, "")

  # Setter dispatch
  lines <- c(lines, paste0(snake, "_set <- function(o, field, value) {"))
  for (i in seq_len(nrow(wrappable_fields))) {
    fname <- field_snakes[i]
    ftype <- wrappable_fields$type[i]
    prefix <- if (i == 1) "  if" else "  } else if"
    lines <- c(lines, paste0(prefix, ' (field == "', fname, '") {'))
    if (ftype %in% names(type_map)) {
      check <- type_map[[ftype]]$check
      label <- tolower(type_map[[ftype]]$label)
      lines <- c(lines, paste0("    if (!", check, "(value)) abort(paste0('`", fname,
                                "` must be ", label, ", not ', friendly_typeof(value), '.'), call = NULL)"))
    }
    lines <- c(lines, paste0("    ", snake, "_set_", fname, "_(o, value)"))
  }
  lines <- c(lines, "  } else {")
  lines <- c(lines, paste0('    abort(paste0("`', snake, '` has no property ", field , "."), call = NULL)'))
  lines <- c(lines, "  }")
  lines <- c(lines, "}")
  lines <- c(lines, "")

  # Getter dispatch
  lines <- c(lines, paste0(snake, "_get <- function(o, field) {"))
  for (i in seq_len(nrow(wrappable_fields))) {
    fname <- field_snakes[i]
    prefix <- if (i == 1) "  if" else "  } else if"
    lines <- c(lines, paste0(prefix, ' (field == "', fname, '") {'))
    lines <- c(lines, paste0("    ", snake, "_get_", fname, "_(o)"))
  }
  lines <- c(lines, "  } else {")
  lines <- c(lines, paste0('    abort(paste0("`', snake, '` has no property ", field , "."), call = NULL)'))
  lines <- c(lines, "  }")
  lines <- c(lines, "}")
  lines <- c(lines, "")

  # S3 methods. raylibr objects are external pointers; anything else with the
  # same class name (e.g., colorspace's S4 "color" objects) gets R's default
  # behavior, so other packages using the class name keep working.
  not_ours <- '  if (typeof(%s) != "externalptr") return(NextMethod())'
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('"$.', snake, '" <- function(o, field) {'))
  lines <- c(lines, sprintf(not_ours, "o"))
  lines <- c(lines, paste0("  ", snake, "_get(o, field)"))
  lines <- c(lines, "}")
  lines <- c(lines, "")
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('"$<-.', snake, '" <- function(o, field, value) {'))
  lines <- c(lines, sprintf(not_ours, "o"))
  lines <- c(lines, paste0("  ", snake, "_set(o, field, value)"))
  lines <- c(lines, "}")
  lines <- c(lines, "")
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('.DollarNames.', snake, ' <- function(x, pattern) {'))
  lines <- c(lines, sprintf(not_ours, "x"))
  lines <- c(lines, paste0('  c(', paste0('"', field_snakes, '"', collapse = ", "), ')'))
  lines <- c(lines, "}")
  lines <- c(lines, "")
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('"[.', snake, '" <- `$.', snake, '`'))
  lines <- c(lines, "")
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('"[[.', snake, '" <- `$.', snake, '`'))
  lines <- c(lines, "")
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('"[<-.', snake, '" <- `$<-.', snake, '`'))
  lines <- c(lines, "")
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0('"[[<-.', snake, '" <- `$<-.', snake, '`'))
  lines <- c(lines, "")

  # print method
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0("print.", snake, " <- function(x, ...) {"))
  lines <- c(lines, sprintf(not_ours, "x"))
  lines <- c(lines, "  cat(as.character(x), \"\\n\")")
  lines <- c(lines, "}")
  lines <- c(lines, "")

  # as.character method
  lines <- c(lines, "#' @export")
  lines <- c(lines, paste0("as.character.", snake, " <- function(x, ...) {"))
  lines <- c(lines, sprintf(not_ours, "x"))
  lines <- c(lines, "  fields <- .DollarNames(x)")
  lines <- c(lines, '  values <- vapply(fields, function(field) {')
  lines <- c(lines, '    val <- x[[field]]')
  lines <- c(lines, '    # Opaque structs, such as the image of a glyph_info, have no fields to show')
  lines <- c(lines, '    if (typeof(val) == "externalptr" && !length(.DollarNames(val))) return(paste0("<", class(val)[1], ">"))')
  lines <- c(lines, '    paste(as.character(val), collapse = ", ")')
  lines <- c(lines, '  }, character(1))')
  lines <- c(lines, '  res <- paste(fields, values, sep = " = ", collapse = ", ")')
  lines <- c(lines, paste0('  paste0("', snake, '(", res, ")")'))
  lines <- c(lines, "}")

  paste(lines, collapse = "\n")
}


# --- Generate enums ----------------------------------------------------------

generate_enums_r <- function(enums) {
  enum_map <- list(
    "ConfigFlags"     = "flag",
    "TraceLogLevel"   = "log_level",
    "KeyboardKey"     = "key",
    "MouseButton"     = "mouse_button",
    "MouseCursor"     = "mouse_cursor",
    "CameraMode"      = "camera_mode",
    "CameraProjection"= "camera_projection",
    "ShaderUniformDataType" = "shader_uniform",
    "MaterialMapIndex"= "material_map_index"
  )

  # Prefix stripping per enum
  prefix_map <- list(
    "ConfigFlags"     = "FLAG_",
    "TraceLogLevel"   = "LOG_",
    "KeyboardKey"     = "KEY_",
    "MouseButton"     = "MOUSE_BUTTON_",
    "MouseCursor"     = "MOUSE_CURSOR_",
    "CameraMode"      = "CAMERA_",
    "CameraProjection"= "CAMERA_",
    "ShaderUniformDataType" = "SHADER_UNIFORM_",
    "MaterialMapIndex"= "MATERIAL_MAP_"
  )

  all_lines <- character(0)

  for (i in seq_len(nrow(enums))) {
    enum_name <- enums$name[i]
    if (!(enum_name %in% names(enum_map))) next

    r_name <- enum_map[[enum_name]]
    prefix <- prefix_map[[enum_name]]
    values <- enums$values[[i]]

    all_lines <- c(all_lines, paste0("#' ", snake_to_title(r_name)))
    all_lines <- c(all_lines, "#'")
    all_lines <- c(all_lines, paste0("#' Enum values for `", r_name, "`."))
    all_lines <- c(all_lines, "#'")

    # Build table rows and list entries together
    table_rows <- character(0)
    entries <- character(0)
    short_names <- character(0)
    for (j in seq_len(nrow(values))) {
      val_name <- values$name[j]
      val_value <- values$value[j]

      # Strip prefix and convert to snake_case
      short_name <- sub(paste0("^", prefix), "", val_name)
      short_name <- tolower(short_name)

      # Skip null/none entries that are just 0 placeholders in some enums
      if (short_name == "null" && enum_name == "KeyboardKey") next

      table_rows <- c(table_rows, paste0("#' | `", short_name, "` | ", val_value, " |"))
      entries <- c(entries, paste0("  ", short_name, " = ", val_value))
      short_names <- c(short_names, short_name)
    }

    # Add markdown table to roxygen
    all_lines <- c(all_lines, "#' | Name | Value |")
    all_lines <- c(all_lines, "#' | --- | ---: |")
    all_lines <- c(all_lines, table_rows)
    all_lines <- c(all_lines, "#'")
    all_lines <- c(all_lines, "#' @docType data")
    all_lines <- c(all_lines, paste0("#' @format A named list of ", length(entries),
                                     " numbers: the raylib values of the names in the table."))
    all_lines <- c(all_lines, "#'")

    # Add examples
    n_vals <- length(short_names)
    ex_idx <- unique(c(1, ceiling(n_vals / 2), n_vals))
    if (n_vals <= 2) ex_idx <- seq_len(n_vals)
    all_lines <- c(all_lines, "#' @examples")
    for (idx in ex_idx) {
      all_lines <- c(all_lines, paste0("#' ", r_name, "$", short_names[idx]))
    }
    all_lines <- c(all_lines, "#'")
    all_lines <- c(all_lines, family_lines(r_name))
    all_lines <- c(all_lines, "#' @export")
    all_lines <- c(all_lines, paste0(r_name, " <- list("))

    all_lines <- c(all_lines, paste(entries, collapse = ",\n"))
    all_lines <- c(all_lines, ")")
    all_lines <- c(all_lines, "")
  }

  paste(all_lines, collapse = "\n")
}


# --- Main generation logic ---------------------------------------------------

cat("Generating raylibr bindings from raylib_api.json...\n")

# 1. Generate C++ files (split by module)
structs <- api$structs
funcs <- api$functions

# Filter to wrappable functions
wrappable_idx <- sapply(seq_len(nrow(funcs)), function(i) can_wrap_function(funcs[i, ]))
wrappable_funcs <- funcs[wrappable_idx, ]
cat(sprintf("  Wrappable functions: %d / %d\n", nrow(wrappable_funcs), nrow(funcs)))

# Classify functions into modules
func_modules <- sapply(wrappable_funcs$name, classify_function)

# Generate struct C++ code
struct_cpp_code <- sapply(seq_len(nrow(structs)), function(i) {
  s <- structs[i, ]
  if (s$name %in% c("Vector2", "Vector3", "Vector4", "Matrix",
                     "FilePathList", "AutomationEvent", "AutomationEventList",
                     "ModelSkeleton")) return(NULL)
  generate_struct_cpp(s)
})
struct_cpp_code <- Filter(Negate(is.null), struct_cpp_code)

# Header for all C++ files
cpp_header <- paste0(
  "// Do not edit by hand.\n",
  "\n",
  '#include "raylibr.h"\n',
  "\n",
  "// [[Rcpp::plugins(cpp11)]]\n"
)

# Write structs to src/structs.cpp
writeLines(paste0(cpp_header, "\n",
                  paste(struct_cpp_code, collapse = "\n\n")),
           "src/structs.cpp")
cat("  Wrote src/structs.cpp\n")

# Write function wrappers split by module (with vectorized versions for draw_*)
n_vectorized <- 0
for (mod in unique(func_modules)) {
  mod_funcs <- wrappable_funcs[func_modules == mod, ]
  mod_cpp <- sapply(seq_len(nrow(mod_funcs)), function(i) {
    generate_function_cpp(mod_funcs[i, ])
  })
  mod_vec_cpp <- sapply(seq_len(nrow(mod_funcs)), function(i) {
    if (is_vectorizable(mod_funcs[i, ])) {
      generate_function_cpp_vectorized(mod_funcs[i, ])
    } else NULL
  })
  mod_vec_cpp <- Filter(Negate(is.null), mod_vec_cpp)
  n_vectorized <- n_vectorized + length(mod_vec_cpp)
  all_cpp <- c(mod_cpp, mod_vec_cpp)
  writeLines(paste0(cpp_header, "\n",
                    paste(all_cpp, collapse = "\n\n")),
             paste0("src/", mod, ".cpp"))
  cat(sprintf("  Wrote src/%s.cpp (%d functions, %d vectorized)\n",
              mod, nrow(mod_funcs), length(mod_vec_cpp)))
}
cat(sprintf("  Total vectorized functions: %d\n", n_vectorized))

# 2. Generate R function wrappers (with vectorization helpers)
r_vec_helpers <- c(
  "# Vectorization helpers for draw_* functions",
  ".vec_len <- function(x) if (is.matrix(x)) nrow(x) else 1L",
  ".vec_recycle <- function(x, n, nc) {",
  "  if (is.matrix(x) && nrow(x) == n) return(x)",
  "  if (!is.matrix(x)) x <- matrix(x, nrow = 1)",
  "  matrix(rep(t(x), length.out = n * nc), ncol = nc, byrow = TRUE)",
  "}",
  '.color_len <- function(x) {',
  '  if (is.list(x) && !inherits(x, "color") && !identical(names(x), c("r", "g", "b", "a"))) length(x)',
  '  else if (is.character(x)) length(x)',
  '  else 1L',
  '}',
  '.color_recycle <- function(x, n) {',
  '  cl <- .color_len(x)',
  '  if (is.character(x)) as.list(rep(x, length.out = n))',
  '  else if (cl > 1L) rep(x, length.out = n)',
  '  else rep(list(x), length.out = n)',
  '}',
  '.struct_len <- function(x) if (is.list(x) && is.null(attr(x, "class"))) length(x) else 1L',
  '.struct_recycle <- function(x, n) {',
  '  if (.struct_len(x) > 1L) rep(x, length.out = n)',
  '  else rep(list(x), length.out = n)',
  '}',
  ""
)
r_func_lines <- c("# Do not edit by hand.", "", r_vec_helpers)
for (i in seq_len(nrow(wrappable_funcs))) {
  r_func_lines <- c(r_func_lines, generate_function_r(wrappable_funcs[i, ]))
}
writeLines(paste(r_func_lines, collapse = "\n"), "R/functions.R")
cat(sprintf("  Wrote R/functions.R (%d functions)\n", nrow(wrappable_funcs)))

# 3. Generate R struct class files
for (i in seq_len(nrow(structs))) {
  s <- structs[i, ]
  if (s$name %in% c("Vector2", "Vector3", "Vector4", "Matrix",
                     "FilePathList", "AutomationEvent", "AutomationEventList",
                     "ModelSkeleton")) next
  r_code <- generate_struct_r(s)
  if (!is.null(r_code)) {
    snake <- get_r_class_name(s$name)
    writeLines(r_code, paste0("R/", snake, ".R"))
    cat(sprintf("  Wrote R/%s.R\n", snake))
  }
}

# 4. Generate enums
enums_code <- generate_enums_r(api$enums)
writeLines(enums_code, "R/enums.R")
cat("  Wrote R/enums.R\n")

# 5. Generate raylibr_types.h (forward declarations for RcppExports.cpp)
types_header <- c(
  "// Do not edit by hand.",
  "",
  "#include <raylib.h>",
  "",
  "typedef Matrix RaylibMatrix;",
  "#undef DEG2RAD",
  "",
  "#include <RcppCommon.h>",
  "",
  "#ifndef __RAYLIB_TYPES__",
  "#define __RAYLIB_TYPES__",
  "",

  "",
  "namespace Rcpp {",
  "",
  "  template <> SEXP wrap(const Vector2& x);",
  "  template <> Vector2 as(SEXP);",
  "  ",
  "  template <> SEXP wrap(const Vector3& x);",
  "  template <> Vector3 as(SEXP);",
  "  ",
  "  template <> SEXP wrap(const Vector4& x);",
  "  template <> Vector4 as(SEXP);",
  "  ",
  "  template <> SEXP wrap(const RaylibMatrix& x);",
  "  template <> RaylibMatrix as(SEXP);",
  ""
)

# Add forward declarations for each wrapped struct
for (i in seq_len(nrow(structs))) {
  s <- structs[i, ]
  if (s$name %in% c("Vector2", "Vector3", "Vector4", "Matrix",
                     "FilePathList", "AutomationEvent", "AutomationEventList",
                     "ModelSkeleton")) next
  cpp_name <- if (s$name == "Texture") "Texture"
              else if (s$name == "RenderTexture") "RenderTexture"
              else s$name
  types_header <- c(types_header,
    paste0("  template <> SEXP wrap(const ", cpp_name, "& x);"),
    paste0("  template <> ", cpp_name, " as(SEXP);"),
    "  "
  )
}

types_header <- c(types_header, "", "}", "", "#endif", "")
writeLines(paste(types_header, collapse = "\n"), "inst/include/raylibr_types.h")
cat("  Wrote inst/include/raylibr_types.h\n")

# --- Generate rlgl bindings ---------------------------------------------------

rlgl_api_file <- "data-raw/rlgl_api.json"
if (file.exists(rlgl_api_file)) {
  cat("\nGenerating rlgl bindings from rlgl_api.json...\n")
  rlgl_api <- fromJSON(rlgl_api_file)
  rlgl_funcs <- rlgl_api$functions

  rlgl_skip <- c(
    # init_window() and close_window() call these; calling them again would
    # destroy raylib's default shader, texture and render batch
    "rlglInit", "rlglClose",
    "rlMultMatrixf",
    "rlEnableStatePointer", "rlLoadExtensions", "rlGetProcAddress",
    "rlGetShaderLocsDefault",
    "rlLoadRenderBatch", "rlUnloadRenderBatch",
    "rlDrawRenderBatch", "rlSetRenderBatchActive",
    "rlLoadVertexBuffer", "rlLoadVertexBufferElement",
    "rlUpdateVertexBuffer", "rlUpdateVertexBufferElements",
    "rlSetVertexAttributeDefault",
    "rlDrawVertexArrayElements", "rlDrawVertexArrayElementsInstanced",
    "rlLoadTexture", "rlLoadTextureCubemap",
    "rlUpdateTexture",
    "rlGetGlTextureFormats", "rlGenTextureMipmaps",
    "rlReadTexturePixels", "rlReadScreenPixels",
    "rlCopyFramebuffer",
    "rlSetUniform", "rlSetUniformMatrices",
    "rlSetShader",
    "rlLoadShaderBuffer", "rlUpdateShaderBuffer", "rlReadShaderBuffer"
  )

  rlgl_type_map <- type_map
  rlgl_type_map[["unsigned short"]] <- list(cpp = "unsigned int", check = "is_unsigned_int", label = "A non-negative integer")

  can_wrap_rlgl <- function(func_row) {
    if (func_row$name %in% rlgl_skip) return(FALSE)
    ret <- func_row$returnType
    if (!(ret %in% names(return_map))) return(FALSE)
    params <- func_row$params[[1]]
    if (is.null(params) || length(params) == 0) return(TRUE)
    if (is.data.frame(params) && nrow(params) == 0) return(TRUE)
    if (is.data.frame(params)) {
      all(sapply(params$type, function(t) t %in% names(rlgl_type_map)))
    } else {
      all(sapply(params, function(p) p$type %in% names(rlgl_type_map)))
    }
  }

  rlgl_pascal_to_snake <- function(x) {
    x <- sub("^rl", "", x)
    pascal_to_snake(x)
  }

  rlgl_wrappable_idx <- sapply(seq_len(nrow(rlgl_funcs)), function(i) can_wrap_rlgl(rlgl_funcs[i, ]))
  rlgl_wrappable <- rlgl_funcs[rlgl_wrappable_idx, ]
  cat(sprintf("  Wrappable rlgl functions: %d / %d\n", nrow(rlgl_wrappable), nrow(rlgl_funcs)))

  rlgl_cpp_lines <- c(cpp_header, "")
  for (i in seq_len(nrow(rlgl_wrappable))) {
    f <- rlgl_wrappable[i, ]
    name <- f$name
    snake <- paste0("rl_", rlgl_pascal_to_snake(name))
    ret_type <- f$returnType
    cpp_ret <- get_cpp_type(ret_type)
    params <- f$params[[1]]

    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      param_str <- ""
      call_str <- ""
    } else {
      cpp_types <- sapply(params$type, function(t) {
        if (t %in% names(rlgl_type_map)) rlgl_type_map[[t]]$cpp else get_cpp_type(t)
      })
      param_names <- field_to_snake(params$name)
      param_str <- paste(cpp_types, param_names, collapse = ", ")
      call_str <- paste(param_names, collapse = ", ")
    }

    rlgl_cpp_lines <- c(rlgl_cpp_lines,
      "// [[Rcpp::export]]",
      paste0(cpp_ret, " ", snake, "_(", param_str, ") {"),
      window_guard(name, snake),
      paste0("  return ", name, "(", call_str, ");"),
      "}",
      ""
    )
  }
  writeLines(paste(rlgl_cpp_lines, collapse = "\n"), "src/rlgl.cpp")
  cat(sprintf("  Wrote src/rlgl.cpp (%d functions)\n", nrow(rlgl_wrappable)))

  rlgl_r_lines <- c("# Do not edit by hand.", "")
  for (i in seq_len(nrow(rlgl_wrappable))) {
    f <- rlgl_wrappable[i, ]
    name <- f$name
    snake <- paste0("rl_", rlgl_pascal_to_snake(name))
    ret_type <- f$returnType
    params <- f$params[[1]]
    desc <- f$description

    lines <- character(0)
    title_words <- strsplit(snake, "_")[[1]]
    title <- paste(toupper(substring(title_words, 1, 1)),
                   substring(title_words, 2), sep = "", collapse = " ")

    lines <- c(lines, paste0("#' ", title))
    lines <- c(lines, "#'")
    if (nzchar(desc)) lines <- c(lines, paste0("#' ", escape_rd(desc), "."))
    lines <- c(lines, "#'")

    if (!is.null(params) && is.data.frame(params) && nrow(params) > 0) {
      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname_snake <- field_to_snake(params$name[j])
        label <- if (ptype %in% names(rlgl_type_map)) rlgl_type_map[[ptype]]$label
                 else paste("A", pascal_to_snake(ptype))
        lines <- c(lines, paste0("#' @param ", pname_snake, " ", label, "."))
      }
      lines <- c(lines, "#'")
    }

    lines <- c(lines, return_lines(snake, name, ret_type,
                                   if (is.null(params) || !is.data.frame(params) || nrow(params) == 0) character(0)
                                   else field_to_snake(params$name)))


    # Examples
    rlgl_param_types <- if (is.null(params) || nrow(params) == 0) character(0) else params$type
    hand_written <- read_example(snake)
    if (!is.null(hand_written)) {
      lines <- c(lines, hand_written)
    } else if (runs_without_window(name, rlgl_param_types)) {
      lines <- c(lines, "#' @examples")
      if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
        lines <- c(lines, paste0("#' ", snake, "()"))
      } else {
        param_names <- field_to_snake(params$name)
        rlgl_example_args <- sapply(seq_len(nrow(params)), function(j) {
          ptype <- params$type[j]
          if (ptype == "unsigned short") ptype <- "unsigned int"
          get_example_value(ptype, param_names[j])
        })
        lines <- c(lines, paste0("#' ", snake, "(", paste(rlgl_example_args, collapse = ", "), ")"))
      }
    } else {
      missing_example(snake)
    }
    lines <- c(lines, "#'")
    lines <- c(lines, "#' @export")

    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      lines <- c(lines, paste0(snake, " <- function() {"))
      lines <- c(lines, paste0("  ", snake, "_()"))
    } else {
      param_names <- field_to_snake(params$name)
      lines <- c(lines, paste0(snake, " <- function(", paste(param_names, collapse = ", "), ") {"))
      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname <- param_names[j]
        if (ptype %in% names(rlgl_type_map)) {
          check <- rlgl_type_map[[ptype]]$check
          label <- tolower(rlgl_type_map[[ptype]]$label)
          lines <- c(lines, paste0("  if (!", check, "(", pname, ")) abort(paste0('`",
                                    pname, "` must be ", label,
                                    ", not ', friendly_typeof(", pname, "), '.'), call = NULL)"))
        }
      }
      lines <- c(lines, paste0("  ", snake, "_(", paste(param_names, collapse = ", "), ")"))
    }
    lines <- c(lines, "}")
    lines <- c(lines, "")

    rlgl_r_lines <- c(rlgl_r_lines, paste(lines, collapse = "\n"))
  }
  writeLines(paste(rlgl_r_lines, collapse = "\n"), "R/rlgl_functions.R")
  cat(sprintf("  Wrote R/rlgl_functions.R (%d functions)\n", nrow(rlgl_wrappable)))
}

# --- Generate raymath bindings ------------------------------------------------

raymath_api_file <- "data-raw/raymath_api.json"
if (file.exists(raymath_api_file)) {
  cat("\nGenerating raymath bindings from raymath_api.json...\n")
  raymath_api <- fromJSON(raymath_api_file)
  raymath_funcs <- raymath_api$functions

  raymath_skip <- c(
    "Vector3OrthoNormalize",
    "QuaternionToAxisAngle",
    "MatrixDecompose",
    "Vector3ToFloatV",
    "MatrixToFloatV"
  )

  raymath_to_snake <- function(name) {
    if (name %in% c("Clamp", "Lerp", "Normalize", "Remap", "Wrap")) {
      return(paste0("float_", tolower(name)))
    }
    pascal_to_snake(name)
  }


  can_wrap_raymath <- function(func_row) {
    if (func_row$name %in% raymath_skip) return(FALSE)
    ret <- func_row$returnType
    if (!(ret %in% names(return_map))) return(FALSE)
    params <- func_row$params[[1]]
    if (is.null(params) || length(params) == 0) return(TRUE)
    if (is.data.frame(params) && nrow(params) == 0) return(TRUE)
    if (is.data.frame(params)) {
      all(sapply(params$type, function(t) t %in% names(type_map)))
    } else {
      all(sapply(params, function(p) p$type %in% names(type_map)))
    }
  }

  raymath_wrappable_idx <- sapply(seq_len(nrow(raymath_funcs)), function(i) can_wrap_raymath(raymath_funcs[i, ]))
  raymath_wrappable <- raymath_funcs[raymath_wrappable_idx, ]
  cat(sprintf("  Wrappable raymath functions: %d / %d\n", nrow(raymath_wrappable), nrow(raymath_funcs)))

  raymath_cpp_lines <- c(cpp_header, "")
  for (i in seq_len(nrow(raymath_wrappable))) {
    f <- raymath_wrappable[i, ]
    name <- f$name
    snake <- raymath_to_snake(name)
    ret_type <- f$returnType
    cpp_ret <- get_cpp_type(ret_type)
    params <- f$params[[1]]

    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      param_str <- ""
      call_str <- ""
    } else {
      cpp_types <- sapply(params$type, get_cpp_type)
      param_names <- field_to_snake(params$name)
      param_str <- paste(cpp_types, param_names, collapse = ", ")
      call_str <- paste(param_names, collapse = ", ")
    }

    raymath_cpp_lines <- c(raymath_cpp_lines,
      "// [[Rcpp::export]]",
      paste0(cpp_ret, " ", snake, "_(", param_str, ") {"),
      paste0("  return ", name, "(", call_str, ");"),
      "}",
      ""
    )
  }
  writeLines(paste(raymath_cpp_lines, collapse = "\n"), "src/raymath_funcs.cpp")
  cat(sprintf("  Wrote src/raymath_funcs.cpp (%d functions)\n", nrow(raymath_wrappable)))

  raymath_r_lines <- c("# Do not edit by hand.", "")
  for (i in seq_len(nrow(raymath_wrappable))) {
    f <- raymath_wrappable[i, ]
    name <- f$name
    snake <- raymath_to_snake(name)
    ret_type <- f$returnType
    params <- f$params[[1]]

    lines <- character(0)
    title_words <- strsplit(snake, "_")[[1]]
    title <- paste(toupper(substring(title_words, 1, 1)),
                   substring(title_words, 2), sep = "", collapse = " ")

    lines <- c(lines, paste0("#' ", title))
    lines <- c(lines, "#'")

    if (!is.null(params) && is.data.frame(params) && nrow(params) > 0) {
      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname_snake <- field_to_snake(params$name[j])
        label <- if (ptype %in% names(type_map)) type_map[[ptype]]$label
                 else paste("A", pascal_to_snake(ptype))
        lines <- c(lines, paste0("#' @param ", pname_snake, " ", label, "."))
      }
      lines <- c(lines, "#'")
    }

    lines <- c(lines, return_lines(snake, name, ret_type,
                                   if (is.null(params) || !is.data.frame(params) || nrow(params) == 0) character(0)
                                   else field_to_snake(params$name)))

    lines <- c(lines, family_lines(snake))

    # Examples
    lines <- c(lines, "#' @examples")
    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      lines <- c(lines, paste0("#' ", snake, "()"))
    } else {
      param_names <- field_to_snake(params$name)
      rm_example_args <- sapply(seq_len(nrow(params)), function(j) {
        get_example_value(params$type[j], param_names[j])
      })
      lines <- c(lines, paste0("#' ", snake, "(", paste(rm_example_args, collapse = ", "), ")"))
    }
    lines <- c(lines, "#'")
    lines <- c(lines, "#' @export")

    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      lines <- c(lines, paste0(snake, " <- function() {"))
      lines <- c(lines, paste0("  ", snake, "_()"))
    } else {
      param_names <- field_to_snake(params$name)
      lines <- c(lines, paste0(snake, " <- function(", paste(param_names, collapse = ", "), ") {"))
      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname <- param_names[j]
        if (ptype %in% names(type_map)) {
          check <- type_map[[ptype]]$check
          label <- tolower(type_map[[ptype]]$label)
          lines <- c(lines, paste0("  if (!", check, "(", pname, ")) abort(paste0('`",
                                    pname, "` must be ", label,
                                    ", not ', friendly_typeof(", pname, "), '.'), call = NULL)"))
        }
      }
      lines <- c(lines, paste0("  ", snake, "_(", paste(param_names, collapse = ", "), ")"))
    }
    lines <- c(lines, "}")
    lines <- c(lines, "")

    raymath_r_lines <- c(raymath_r_lines, paste(lines, collapse = "\n"))
  }
  writeLines(paste(raymath_r_lines, collapse = "\n"), "R/raymath_functions.R")
  cat(sprintf("  Wrote R/raymath_functions.R (%d functions)\n", nrow(raymath_wrappable)))
}

# --- Generate raygui bindings -------------------------------------------------

raygui_api_file <- "data-raw/raygui_api.json"
if (file.exists(raygui_api_file)) {
  cat("\nGenerating raygui bindings from raygui_api.json...\n")
  raygui_api <- fromJSON(raygui_api_file)
  raygui_funcs <- raygui_api$functions

  raygui_skip <- c(
    "GuiIconText", "GuiGetIcons", "GuiLoadIcons", "GuiLoadIconsFromMemory",
    "GuiLoadStyleFromMemory",
    "GuiListViewEx", "GuiTabBarEx",
    "GuiScrollPanel", "GuiTextBox", "GuiTextInputBox", "GuiValueBoxFloat"
  )

  raygui_ptr_types <- c("bool *", "int *", "float *", "Color *", "Vector2 *", "Vector3 *")

  is_output_ptr <- function(ptype) {
    ptype %in% raygui_ptr_types
  }

  ptr_base_type <- function(ptype) {
    sub(" \\*$", "", ptype)
  }

  can_wrap_raygui <- function(func_row) {
    if (func_row$name %in% raygui_skip) return(FALSE)
    ret <- func_row$returnType
    if (!(ret %in% names(return_map))) return(FALSE)
    params <- func_row$params[[1]]
    if (is.null(params) || length(params) == 0) return(TRUE)
    if (is.data.frame(params) && nrow(params) == 0) return(TRUE)
    if (is.data.frame(params)) {
      all(sapply(params$type, function(t) {
        if (is_output_ptr(t)) {
          ptr_base_type(t) %in% names(type_map)
        } else if (grepl("\\*", t) && t != "const char *") {
          FALSE
        } else {
          t %in% names(type_map)
        }
      }))
    } else {
      all(sapply(params, function(p) {
        t <- p$type
        if (is_output_ptr(t)) {
          ptr_base_type(t) %in% names(type_map)
        } else if (grepl("\\*", t) && t != "const char *") {
          FALSE
        } else {
          t %in% names(type_map)
        }
      }))
    }
  }

  has_output_ptrs <- function(func_row) {
    params <- func_row$params[[1]]
    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) return(FALSE)
    any(sapply(params$type, is_output_ptr))
  }

  raygui_wrappable_idx <- sapply(seq_len(nrow(raygui_funcs)), function(i) can_wrap_raygui(raygui_funcs[i, ]))
  raygui_wrappable <- raygui_funcs[raygui_wrappable_idx, ]
  cat(sprintf("  Wrappable raygui functions: %d / %d\n", nrow(raygui_wrappable), nrow(raygui_funcs)))

  # Static helpers for struct-to-R conversion in List::create
  raygui_cpp_helpers <- c(
    "static Rcpp::NumericVector gui_vec2_to_r(Vector2 v) {",
    "  Rcpp::NumericVector r(2);",
    "  r[0] = v.x; r[1] = v.y;",
    '  r.names() = Rcpp::CharacterVector::create("x", "y");',
    "  return r;",
    "}",
    "",
    "static Rcpp::NumericVector gui_vec3_to_r(Vector3 v) {",
    "  Rcpp::NumericVector r(3);",
    "  r[0] = v.x; r[1] = v.y; r[2] = v.z;",
    '  r.names() = Rcpp::CharacterVector::create("x", "y", "z");',
    "  return r;",
    "}",
    "",
    "static Rcpp::IntegerVector gui_color_to_r(Color c) {",
    "  Rcpp::IntegerVector r(4);",
    "  r[0] = c.r; r[1] = c.g; r[2] = c.b; r[3] = c.a;",
    '  r.names() = Rcpp::CharacterVector::create("r", "g", "b", "a");',
    "  return r;",
    "}",
    ""
  )

  # Map output pointer base types to their C++ wrapper and list conversion
  ptr_cpp_type <- function(base_type) {
    if (base_type %in% names(type_map)) return(type_map[[base_type]]$cpp)
    base_type
  }

  ptr_to_list_expr <- function(base_type, var_name) {
    if (base_type == "Vector2") return(paste0("gui_vec2_to_r(", var_name, ")"))
    if (base_type == "Vector3") return(paste0("gui_vec3_to_r(", var_name, ")"))
    if (base_type == "Color") return(paste0("gui_color_to_r(", var_name, ")"))
    if (base_type == "float") return(paste0("(double)", var_name))
    var_name
  }

  ptr_r_doc <- function(base_type) {
    if (base_type == "bool") return("logical")
    if (base_type == "int") return("integer")
    if (base_type == "float") return("number")
    if (base_type == "Color") return("color")
    if (base_type == "Vector2") return("numeric vector of length 2")
    if (base_type == "Vector3") return("numeric vector of length 3")
    tolower(base_type)
  }

  raygui_cpp_lines <- c(cpp_header, raygui_cpp_helpers)
  for (i in seq_len(nrow(raygui_wrappable))) {
    f <- raygui_wrappable[i, ]
    name <- f$name
    snake <- pascal_to_snake(name)
    ret_type <- f$returnType
    params <- f$params[[1]]
    uses_ptrs <- has_output_ptrs(f)

    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      # No params
      cpp_ret <- get_cpp_type(ret_type)
      raygui_cpp_lines <- c(raygui_cpp_lines,
        "// [[Rcpp::export]]",
        paste0(cpp_ret, " ", snake, "_() {"),
        window_guard(name, snake),
        paste0("  return ", name, "();"),
        "}",
        ""
      )
    } else if (!uses_ptrs) {
      # Simple function (no output pointers)
      cpp_ret <- get_cpp_type(ret_type)
      cpp_types <- sapply(params$type, get_cpp_type)
      param_names <- field_to_snake(params$name)
      param_str <- paste(cpp_types, param_names, collapse = ", ")
      call_str <- paste(param_names, collapse = ", ")

      raygui_cpp_lines <- c(raygui_cpp_lines,
        "// [[Rcpp::export]]",
        paste0(cpp_ret, " ", snake, "_(", param_str, ") {"),
        window_guard(name, snake),
        paste0("  return ", name, "(", call_str, ");"),
        "}",
        ""
      )
    } else {
      # Output pointer function — returns Rcpp::List
      cpp_params <- character(0)
      call_args <- character(0)
      list_entries <- character(0)

      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname <- field_to_snake(params$name[j])

        if (is_output_ptr(ptype)) {
          base <- ptr_base_type(ptype)
          cpp_t <- ptr_cpp_type(base)
          cpp_params <- c(cpp_params, paste(cpp_t, pname))
          call_args <- c(call_args, paste0("&", pname))
          list_entries <- c(list_entries,
            paste0('Rcpp::Named("', pname, '") = ', ptr_to_list_expr(base, pname)))
        } else {
          cpp_t <- get_cpp_type(ptype)
          cpp_params <- c(cpp_params, paste(cpp_t, pname))
          call_args <- c(call_args, pname)
        }
      }

      raygui_cpp_lines <- c(raygui_cpp_lines,
        "// [[Rcpp::export]]",
        paste0("Rcpp::List ", snake, "_(", paste(cpp_params, collapse = ", "), ") {"),
        window_guard(name, snake),
        paste0("  int result = ", name, "(", paste(call_args, collapse = ", "), ");"),
        paste0("  return Rcpp::List::create(Rcpp::Named(\"result\") = result, ",
               paste(list_entries, collapse = ", "), ");"),
        "}",
        ""
      )
    }
  }
  writeLines(paste(raygui_cpp_lines, collapse = "\n"), "src/raygui_funcs.cpp")
  cat(sprintf("  Wrote src/raygui_funcs.cpp (%d functions)\n", nrow(raygui_wrappable)))

  # --- Generate R wrappers ---
  raygui_r_lines <- c("# Do not edit by hand.", "")
  for (i in seq_len(nrow(raygui_wrappable))) {
    f <- raygui_wrappable[i, ]
    name <- f$name
    snake <- pascal_to_snake(name)
    ret_type <- f$returnType
    params <- f$params[[1]]
    desc <- f$description
    uses_ptrs <- has_output_ptrs(f)

    lines <- character(0)
    title_words <- strsplit(snake, "_")[[1]]
    title <- paste(toupper(substring(title_words, 1, 1)),
                   substring(title_words, 2), sep = "", collapse = " ")

    lines <- c(lines, paste0("#' ", title))
    lines <- c(lines, "#'")
    if (!is.null(desc) && nzchar(desc)) lines <- c(lines, paste0("#' ", escape_rd(desc), "."))
    if (!is.null(desc) && nzchar(desc)) lines <- c(lines, "#'")

    if (!is.null(params) && is.data.frame(params) && nrow(params) > 0) {
      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname_snake <- field_to_snake(params$name[j])

        if (is_output_ptr(ptype)) {
          base <- ptr_base_type(ptype)
          label <- if (base %in% names(type_map)) type_map[[base]]$label
                   else paste("A", tolower(base))
          lines <- c(lines, paste0("#' @param ", pname_snake, " ", label, " (current value)."))
        } else {
          label <- if (ptype %in% names(type_map)) type_map[[ptype]]$label
                   else paste("A", pascal_to_snake(ptype))
          lines <- c(lines, paste0("#' @param ", pname_snake, " ", label, "."))
        }
      }
      lines <- c(lines, "#'")
    }

    lines <- c(lines, return_lines(snake, name, ret_type,
                                   if (is.null(params) || nrow(params) == 0) character(0) else field_to_snake(params$name)))

    lines <- c(lines, family_lines(snake))

    # Examples
    gui_param_types <- if (is.null(params) || nrow(params) == 0) character(0) else params$type
    hand_written <- read_example(snake)
    if (!is.null(hand_written)) {
      lines <- c(lines, hand_written)
    } else if (runs_without_window(name, gui_param_types)) {
      lines <- c(lines, "#' @examples")
      if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
        lines <- c(lines, paste0("#' ", snake, "()"))
      } else {
        param_names <- field_to_snake(params$name)
        gui_example_args <- sapply(seq_len(nrow(params)), function(j) {
          ptype <- params$type[j]
          if (is_output_ptr(ptype)) ptype <- ptr_base_type(ptype)
          get_example_value(ptype, param_names[j])
        })
        lines <- c(lines, paste0("#' ", snake, "(", paste(gui_example_args, collapse = ", "), ")"))
      }
    } else {
      missing_example(snake)
    }
    lines <- c(lines, "#'")
    lines <- c(lines, "#' @export")

    if (is.null(params) || (is.data.frame(params) && nrow(params) == 0)) {
      lines <- c(lines, paste0(snake, " <- function() {"))
      lines <- c(lines, paste0("  ", snake, "_()"))
    } else {
      param_names <- field_to_snake(params$name)
      lines <- c(lines, paste0(snake, " <- function(", paste(param_names, collapse = ", "), ") {"))
      for (j in seq_len(nrow(params))) {
        ptype <- params$type[j]
        pname <- param_names[j]
        check_type <- if (is_output_ptr(ptype)) ptr_base_type(ptype) else ptype
        if (check_type %in% names(type_map)) {
          check <- type_map[[check_type]]$check
          label <- tolower(type_map[[check_type]]$label)
          lines <- c(lines, paste0("  if (!", check, "(", pname, ")) abort(paste0('`",
                                    pname, "` must be ", label,
                                    ", not ', friendly_typeof(", pname, "), '.'), call = NULL)"))
        }
      }
      lines <- c(lines, paste0("  ", snake, "_(", paste(param_names, collapse = ", "), ")"))
    }
    lines <- c(lines, "}")
    lines <- c(lines, "")

    raygui_r_lines <- c(raygui_r_lines, paste(lines, collapse = "\n"))
  }
  writeLines(paste(raygui_r_lines, collapse = "\n"), "R/raygui_functions.R")
  cat(sprintf("  Wrote R/raygui_functions.R (%d functions)\n", nrow(raygui_wrappable)))

  # --- Generate raygui enums ---
  raygui_enums <- raygui_api$enums
  if (!is.null(raygui_enums) && nrow(raygui_enums) > 0) {
    raygui_enum_map <- list(
      "GuiResult"                = list(r_name = "gui_result",                  prefix = "RESULT_"),
      "GuiState"                 = list(r_name = "gui_state",                   prefix = "STATE_"),
      "GuiTextAlignment"         = list(r_name = "gui_text_alignment",          prefix = "TEXT_ALIGN_"),
      "GuiTextAlignmentVertical" = list(r_name = "gui_text_alignment_vertical", prefix = "TEXT_ALIGN_"),
      "GuiTextWrapMode"          = list(r_name = "gui_text_wrap_mode",          prefix = "TEXT_WRAP_"),
      "GuiControl"               = list(r_name = "gui_control",                 prefix = ""),
      "GuiControlProperty"       = list(r_name = "gui_control_property",        prefix = ""),
      "GuiDefaultProperty"       = list(r_name = "gui_default_property",        prefix = ""),
      "GuiToggleProperty"        = list(r_name = "gui_toggle_property",         prefix = ""),
      "GuiSliderProperty"        = list(r_name = "gui_slider_property",         prefix = ""),
      "GuiProgressBarProperty"   = list(r_name = "gui_progress_bar_property",   prefix = ""),
      "GuiScrollBarProperty"     = list(r_name = "gui_scroll_bar_property",     prefix = ""),
      "GuiCheckBoxProperty"      = list(r_name = "gui_check_box_property",      prefix = ""),
      "GuiComboBoxProperty"      = list(r_name = "gui_combo_box_property",      prefix = ""),
      "GuiDropdownBoxProperty"   = list(r_name = "gui_dropdown_box_property",   prefix = ""),
      "GuiTextBoxProperty"       = list(r_name = "gui_text_box_property",       prefix = ""),
      "GuiValueBoxProperty"      = list(r_name = "gui_value_box_property",      prefix = ""),
      "GuiTabBarProperty"        = list(r_name = "gui_tab_bar_property",        prefix = ""),
      "GuiListViewProperty"      = list(r_name = "gui_list_view_property",      prefix = ""),
      "GuiColorPickerProperty"   = list(r_name = "gui_color_picker_property",   prefix = ""),
      "GuiIconName"              = list(r_name = "gui_icon",                    prefix = "ICON_")
    )

    enum_lines <- c("# Do not edit by hand.", "")
    for (i in seq_len(nrow(raygui_enums))) {
      enum_name <- raygui_enums$name[i]
      if (!(enum_name %in% names(raygui_enum_map))) next

      cfg <- raygui_enum_map[[enum_name]]
      r_name <- cfg$r_name
      prefix <- cfg$prefix
      values <- raygui_enums$values[[i]]

      enum_lines <- c(enum_lines, paste0("#' ", snake_to_title(r_name)))
      enum_lines <- c(enum_lines, "#'")
      enum_lines <- c(enum_lines, paste0("#' Enum values for `", r_name, "`."))
      enum_lines <- c(enum_lines, "#'")

      r_reserved <- c("if", "else", "repeat", "while", "function", "for", "in",
                       "next", "break", "TRUE", "FALSE", "NULL", "Inf", "NaN",
                       "NA", "NA_integer_", "NA_real_", "NA_complex_", "NA_character_")
      table_rows <- character(0)
      entries <- character(0)
      example_names <- character(0)
      for (j in seq_len(nrow(values))) {
        val_name <- values$name[j]
        val_value <- values$value[j]
        short_name <- if (nzchar(prefix)) sub(paste0("^", prefix), "", val_name) else val_name
        short_name <- tolower(short_name)
        clean_name <- short_name
        if (short_name %in% r_reserved || grepl("^[0-9]", short_name)) {
          table_rows <- c(table_rows, paste0("#' | `", short_name, "` | ", val_value, " |"))
          short_name <- paste0("`", short_name, "`")
          example_names <- c(example_names, paste0('[["', clean_name, '"]]'))
        } else {
          table_rows <- c(table_rows, paste0("#' | `", short_name, "` | ", val_value, " |"))
          example_names <- c(example_names, paste0("$", clean_name))
        }
        entries <- c(entries, paste0("  ", short_name, " = ", val_value, "L"))
      }

      # Add markdown table to roxygen
      enum_lines <- c(enum_lines, "#' | Name | Value |")
      enum_lines <- c(enum_lines, "#' | --- | ---: |")
      enum_lines <- c(enum_lines, table_rows)
      enum_lines <- c(enum_lines, "#'")
      enum_lines <- c(enum_lines, "#' @docType data")
      enum_lines <- c(enum_lines, paste0("#' @format A named list of ", length(entries),
                                         " integers: the raygui values of the names in the table."))
      enum_lines <- c(enum_lines, "#'")

      # Add examples
      n_vals <- length(example_names)
      ex_idx <- unique(c(1, ceiling(n_vals / 2), n_vals))
      if (n_vals <= 2) ex_idx <- seq_len(n_vals)
      enum_lines <- c(enum_lines, "#' @examples")
      for (idx in ex_idx) {
        enum_lines <- c(enum_lines, paste0("#' ", r_name, example_names[idx]))
      }
      enum_lines <- c(enum_lines, "#'")
      enum_lines <- c(enum_lines, family_lines(r_name))
      enum_lines <- c(enum_lines, "#' @export")
      enum_lines <- c(enum_lines, paste0(r_name, " <- list("))

      enum_lines <- c(enum_lines, paste(entries, collapse = ",\n"))
      enum_lines <- c(enum_lines, ")")
      enum_lines <- c(enum_lines, "")
    }
    writeLines(paste(enum_lines, collapse = "\n"), "R/raygui_enums.R")
    cat(sprintf("  Wrote R/raygui_enums.R (%d enums)\n",
                sum(raygui_enums$name %in% names(raygui_enum_map))))
  }
}

# --- Family lists (needs all R files written above) ---------------------------

write_families_r()

if (length(ls(values_missing)) > 0) {
  message("No @return text in data-raw/return_values.csv for:\n", paste(ls(values_missing), collapse = "\n"))
  stop(length(ls(values_missing)), " functions have no @return text.", call. = FALSE)
}
unused_values <- setdiff(return_values$name, ls(values_used))
if (length(unused_values) > 0) {
  stop("Unused rows in data-raw/return_values.csv: ", paste(unused_values, collapse = ", "), call. = FALSE)
}

if (length(ls(examples_missing)) > 0) {
  message("No runnable example for:\n", paste(ls(examples_missing), collapse = "\n"))
  stop(length(ls(examples_missing)), " functions have no runnable example; add them to data-raw/examples/.",
       call. = FALSE)
}

# An example file whose name matches no generated function is a typo or is
# left over from a function that is no longer wrapped
unused_examples <- setdiff(sub("\\.R$", "", list.files("data-raw/examples", pattern = "\\.R$")),
                           ls(examples_used))
if (length(unused_examples) > 0) {
  stop("Unused files in data-raw/examples: ", paste0(unused_examples, ".R", collapse = ", "), call. = FALSE)
}

cat("\nDone! Now run:\n")
cat("  Rcpp::compileAttributes()\n")
cat("  devtools::document()\n")
