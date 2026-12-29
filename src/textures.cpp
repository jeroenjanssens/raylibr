// Do not edit by hand.

#include "raylibr.h"

// [[Rcpp::plugins(cpp11)]]

// [[Rcpp::export]]
void begin_texture_mode_(RenderTexture2D target) {
  raylibr_require_window("begin_texture_mode");
  return BeginTextureMode(target);
}

// [[Rcpp::export]]
void end_texture_mode_() {
  raylibr_require_window("end_texture_mode");
  return EndTextureMode();
}

// [[Rcpp::export]]
Image load_image_(const char * file_name) {
  return LoadImage(file_name);
}

// [[Rcpp::export]]
Image load_image_raw_(const char * file_name, int width, int height, int format, int header_size) {
  return LoadImageRaw(file_name, width, height, format, header_size);
}

// [[Rcpp::export]]
Image load_image_from_texture_(Texture2D texture) {
  raylibr_require_window("load_image_from_texture");
  return LoadImageFromTexture(texture);
}

// [[Rcpp::export]]
Image load_image_from_screen_() {
  raylibr_require_window("load_image_from_screen");
  return LoadImageFromScreen();
}

// [[Rcpp::export]]
bool is_image_valid_(Image image) {
  return IsImageValid(image);
}

// [[Rcpp::export]]
void unload_image_(Image image) {
  return UnloadImage(image);
}

// [[Rcpp::export]]
bool export_image_(Image image, const char * file_name) {
  return ExportImage(image, file_name);
}

// [[Rcpp::export]]
bool export_image_as_code_(Image image, const char * file_name) {
  return ExportImageAsCode(image, file_name);
}

// [[Rcpp::export]]
Image gen_image_color_(int width, int height, Color color) {
  return GenImageColor(width, height, color);
}

// [[Rcpp::export]]
Image gen_image_gradient_linear_(int width, int height, int direction, Color start, Color end) {
  return GenImageGradientLinear(width, height, direction, start, end);
}

// [[Rcpp::export]]
Image gen_image_gradient_radial_(int width, int height, float density, Color inner, Color outer) {
  return GenImageGradientRadial(width, height, density, inner, outer);
}

// [[Rcpp::export]]
Image gen_image_gradient_square_(int width, int height, float density, Color inner, Color outer) {
  return GenImageGradientSquare(width, height, density, inner, outer);
}

// [[Rcpp::export]]
Image gen_image_checked_(int width, int height, int checks_x, int checks_y, Color col1, Color col2) {
  return GenImageChecked(width, height, checks_x, checks_y, col1, col2);
}

// [[Rcpp::export]]
Image gen_image_white_noise_(int width, int height, float factor) {
  return GenImageWhiteNoise(width, height, factor);
}

// [[Rcpp::export]]
Image gen_image_perlin_noise_(int width, int height, int offset_x, int offset_y, float scale) {
  return GenImagePerlinNoise(width, height, offset_x, offset_y, scale);
}

// [[Rcpp::export]]
Image gen_image_cellular_(int width, int height, int tile_size) {
  return GenImageCellular(width, height, tile_size);
}

// [[Rcpp::export]]
Image gen_image_text_(int width, int height, const char * text) {
  return GenImageText(width, height, text);
}

// [[Rcpp::export]]
Image image_copy_(Image image) {
  return ImageCopy(image);
}

// [[Rcpp::export]]
Image image_from_image_(Image image, Rectangle rec) {
  return ImageFromImage(image, rec);
}

// [[Rcpp::export]]
Image image_from_channel_(Image image, int selected_channel) {
  return ImageFromChannel(image, selected_channel);
}

// [[Rcpp::export]]
void image_format_(SEXP image, int new_format) {
  Image *image_ptr = raylibr_image_ptr(image, "image", true);
  raylibr_check_number(new_format, "new_format");
  raylibr_check_format(image_ptr, new_format);
  return ImageFormat(image_ptr, new_format);
}

// [[Rcpp::export]]
void image_to_pot_(SEXP image, Color fill) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_pot(image_ptr);
  raylibr_drop_display_size(image);
  return ImageToPOT(image_ptr, fill);
}

// [[Rcpp::export]]
void image_crop_(SEXP image, Rectangle crop) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(crop, "crop");
  crop = raylibr_check_crop(image_ptr, crop);
  raylibr_drop_display_size(image);
  return ImageCrop(image_ptr, crop);
}

// [[Rcpp::export]]
void image_alpha_crop_(SEXP image, float threshold) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(threshold, "threshold");
  raylibr_drop_display_size(image);
  return ImageAlphaCrop(image_ptr, threshold);
}

// [[Rcpp::export]]
void image_alpha_clear_(SEXP image, Color color, float threshold) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(threshold, "threshold");
  return ImageAlphaClear(image_ptr, color, threshold);
}

// [[Rcpp::export]]
void image_alpha_mask_(SEXP image, Image alpha_mask) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_image(alpha_mask, "alpha_mask");
  alpha_mask.mipmaps = 1;
  return ImageAlphaMask(image_ptr, alpha_mask);
}

// [[Rcpp::export]]
void image_alpha_premultiply_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageAlphaPremultiply(image_ptr);
}

// [[Rcpp::export]]
void image_blur_gaussian_(SEXP image, int blur_size) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(blur_size, "blur_size");
  raylibr_check_blur(image_ptr, blur_size);
  return ImageBlurGaussian(image_ptr, blur_size);
}

// [[Rcpp::export]]
void image_resize_(SEXP image, int new_width, int new_height) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(new_width, "new_width");
  raylibr_check_number(new_height, "new_height");
  raylibr_check_size(image_ptr, new_width, new_height);
  raylibr_drop_display_size(image);
  return ImageResize(image_ptr, new_width, new_height);
}

// [[Rcpp::export]]
void image_resize_nn_(SEXP image, int new_width, int new_height) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(new_width, "new_width");
  raylibr_check_number(new_height, "new_height");
  raylibr_check_size(image_ptr, new_width, new_height);
  raylibr_drop_display_size(image);
  return ImageResizeNN(image_ptr, new_width, new_height);
}

// [[Rcpp::export]]
void image_resize_canvas_(SEXP image, int new_width, int new_height, int offset_x, int offset_y, Color fill) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(new_width, "new_width");
  raylibr_check_number(new_height, "new_height");
  raylibr_check_number(offset_x, "offset_x");
  raylibr_check_number(offset_y, "offset_y");
  raylibr_check_canvas(image_ptr, new_width, new_height, offset_x, offset_y);
  raylibr_drop_display_size(image);
  return ImageResizeCanvas(image_ptr, new_width, new_height, offset_x, offset_y, fill);
}

// [[Rcpp::export]]
void image_mipmaps_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image", true);
  raylibr_check_mipmaps(image_ptr);
  return ImageMipmaps(image_ptr);
}

// [[Rcpp::export]]
void image_dither_(SEXP image, int r_bpp, int g_bpp, int b_bpp, int a_bpp) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(r_bpp, "r_bpp");
  raylibr_check_number(g_bpp, "g_bpp");
  raylibr_check_number(b_bpp, "b_bpp");
  raylibr_check_number(a_bpp, "a_bpp");
  raylibr_check_dither(r_bpp, g_bpp, b_bpp, a_bpp);
  return ImageDither(image_ptr, r_bpp, g_bpp, b_bpp, a_bpp);
}

// [[Rcpp::export]]
void image_flip_vertical_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageFlipVertical(image_ptr);
}

// [[Rcpp::export]]
void image_flip_horizontal_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageFlipHorizontal(image_ptr);
}

// [[Rcpp::export]]
void image_rotate_(SEXP image, int degrees) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(degrees, "degrees");
  raylibr_check_rotate(image_ptr);
  raylibr_drop_display_size(image);
  return ImageRotate(image_ptr, degrees);
}

// [[Rcpp::export]]
void image_rotate_cw_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_drop_display_size(image);
  return ImageRotateCW(image_ptr);
}

// [[Rcpp::export]]
void image_rotate_ccw_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_drop_display_size(image);
  return ImageRotateCCW(image_ptr);
}

// [[Rcpp::export]]
void image_color_tint_(SEXP image, Color color) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageColorTint(image_ptr, color);
}

// [[Rcpp::export]]
void image_color_invert_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageColorInvert(image_ptr);
}

// [[Rcpp::export]]
void image_color_grayscale_(SEXP image) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageColorGrayscale(image_ptr);
}

// [[Rcpp::export]]
void image_color_contrast_(SEXP image, int contrast) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(contrast, "contrast");
  return ImageColorContrast(image_ptr, contrast);
}

// [[Rcpp::export]]
void image_color_brightness_(SEXP image, int brightness) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  raylibr_check_number(brightness, "brightness");
  return ImageColorBrightness(image_ptr, brightness);
}

// [[Rcpp::export]]
void image_color_replace_(SEXP image, Color color, Color replace) {
  Image *image_ptr = raylibr_image_ptr(image, "image");
  return ImageColorReplace(image_ptr, color, replace);
}

// [[Rcpp::export]]
Rectangle get_image_alpha_border_(Image image, float threshold) {
  return GetImageAlphaBorder(image, threshold);
}

// [[Rcpp::export]]
Color get_image_color_(Image image, int x, int y) {
  return GetImageColor(image, x, y);
}

// [[Rcpp::export]]
void image_clear_background_(SEXP dst, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  return ImageClearBackground(dst_ptr, color);
}

// [[Rcpp::export]]
void image_draw_pixel_(SEXP dst, int pos_x, int pos_y, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(pos_x, "pos_x");
  raylibr_check_number(pos_y, "pos_y");
  return ImageDrawPixel(dst_ptr, pos_x, pos_y, color);
}

// [[Rcpp::export]]
void image_draw_pixel_v_(SEXP dst, Vector2 position, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(position, "position");
  return ImageDrawPixelV(dst_ptr, position, color);
}

// [[Rcpp::export]]
void image_draw_line_(SEXP dst, int start_pos_x, int start_pos_y, int end_pos_x, int end_pos_y, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(start_pos_x, "start_pos_x");
  raylibr_check_number(start_pos_y, "start_pos_y");
  raylibr_check_number(end_pos_x, "end_pos_x");
  raylibr_check_number(end_pos_y, "end_pos_y");
  return ImageDrawLine(dst_ptr, start_pos_x, start_pos_y, end_pos_x, end_pos_y, color);
}

// [[Rcpp::export]]
void image_draw_line_v_(SEXP dst, Vector2 start, Vector2 end, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(start, "start");
  raylibr_check_number(end, "end");
  return ImageDrawLineV(dst_ptr, start, end, color);
}

// [[Rcpp::export]]
void image_draw_line_ex_(SEXP dst, Vector2 start, Vector2 end, int thick, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(start, "start");
  raylibr_check_number(end, "end");
  raylibr_check_number(thick, "thick");
  return ImageDrawLineEx(dst_ptr, start, end, thick, color);
}

// [[Rcpp::export]]
void image_draw_triangle_(SEXP dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(v1, "v1");
  raylibr_check_number(v2, "v2");
  raylibr_check_number(v3, "v3");
  return ImageDrawTriangle(dst_ptr, v1, v2, v3, color);
}

// [[Rcpp::export]]
void image_draw_triangle_gradient_(SEXP dst, Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(v1, "v1");
  raylibr_check_number(v2, "v2");
  raylibr_check_number(v3, "v3");
  return ImageDrawTriangleGradient(dst_ptr, v1, v2, v3, c1, c2, c3);
}

// [[Rcpp::export]]
void image_draw_triangle_lines_(SEXP dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(v1, "v1");
  raylibr_check_number(v2, "v2");
  raylibr_check_number(v3, "v3");
  return ImageDrawTriangleLines(dst_ptr, v1, v2, v3, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_(SEXP dst, int pos_x, int pos_y, int width, int height, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(pos_x, "pos_x");
  raylibr_check_number(pos_y, "pos_y");
  raylibr_check_number(width, "width");
  raylibr_check_number(height, "height");
  return ImageDrawRectangle(dst_ptr, pos_x, pos_y, width, height, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_v_(SEXP dst, Vector2 position, Vector2 size, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(position, "position");
  raylibr_check_number(size, "size");
  return ImageDrawRectangleV(dst_ptr, position, size, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_rec_(SEXP dst, Rectangle rec, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(rec, "rec");
  return ImageDrawRectangleRec(dst_ptr, rec, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_pro_(SEXP dst, Rectangle rec, Vector2 origin, float rotation, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(rec, "rec");
  raylibr_check_number(origin, "origin");
  raylibr_check_number(rotation, "rotation");
  return ImageDrawRectanglePro(dst_ptr, rec, origin, rotation, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_lines_(SEXP dst, int pos_x, int pos_y, int width, int height, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(pos_x, "pos_x");
  raylibr_check_number(pos_y, "pos_y");
  raylibr_check_number(width, "width");
  raylibr_check_number(height, "height");
  return ImageDrawRectangleLines(dst_ptr, pos_x, pos_y, width, height, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_lines_ex_(SEXP dst, Rectangle rec, int thick, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(rec, "rec");
  raylibr_check_number(thick, "thick");
  return ImageDrawRectangleLinesEx(dst_ptr, rec, thick, color);
}

// [[Rcpp::export]]
void image_draw_rectangle_gradient_ex_(SEXP dst, Rectangle rec, Color col1, Color col2, Color col3, Color col4) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(rec, "rec");
  return ImageDrawRectangleGradientEx(dst_ptr, rec, col1, col2, col3, col4);
}

// [[Rcpp::export]]
void image_draw_circle_(SEXP dst, int center_x, int center_y, int radius, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(center_x, "center_x");
  raylibr_check_number(center_y, "center_y");
  raylibr_check_number(radius, "radius");
  return ImageDrawCircle(dst_ptr, center_x, center_y, radius, color);
}

// [[Rcpp::export]]
void image_draw_circle_v_(SEXP dst, Vector2 center, int radius, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(center, "center");
  raylibr_check_number(radius, "radius");
  return ImageDrawCircleV(dst_ptr, center, radius, color);
}

// [[Rcpp::export]]
void image_draw_circle_lines_(SEXP dst, int center_x, int center_y, int radius, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(center_x, "center_x");
  raylibr_check_number(center_y, "center_y");
  raylibr_check_number(radius, "radius");
  return ImageDrawCircleLines(dst_ptr, center_x, center_y, radius, color);
}

// [[Rcpp::export]]
void image_draw_circle_lines_v_(SEXP dst, Vector2 center, int radius, Color color) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(center, "center");
  raylibr_check_number(radius, "radius");
  return ImageDrawCircleLinesV(dst_ptr, center, radius, color);
}

// [[Rcpp::export]]
void image_draw_circle_gradient_(SEXP dst, Vector2 center, float radius, Color inner, Color outer) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(center, "center");
  raylibr_check_number(radius, "radius");
  return ImageDrawCircleGradient(dst_ptr, center, radius, inner, outer);
}

// [[Rcpp::export]]
void image_draw_image_(SEXP dst, Image src, int pos_x, int pos_y, Color tint) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_image(src, "src");
  src.mipmaps = 1;
  raylibr_check_number(pos_x, "pos_x");
  raylibr_check_number(pos_y, "pos_y");
  Rectangle src_rec = {0, 0, (float)src.width, (float)src.height};
  Rectangle dst_rec = {(float)pos_x, (float)pos_y, src_rec.width, src_rec.height};
  if (!raylibr_image_visible(dst_ptr, src, src_rec, dst_rec)) return;
  return ImageDrawImage(dst_ptr, src, pos_x, pos_y, tint);
}

// [[Rcpp::export]]
void image_draw_image_ex_(SEXP dst, Image src, Vector2 position, float rotation, float scale, Color tint) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_image(src, "src");
  src.mipmaps = 1;
  raylibr_check_number(position, "position");
  raylibr_check_number(rotation, "rotation");
  raylibr_check_number(scale, "scale");
  return ImageDrawImageEx(dst_ptr, src, position, rotation, scale, tint);
}

// [[Rcpp::export]]
void image_draw_image_rec_(SEXP dst, Image src, Rectangle src_rec, Vector2 position, Color tint) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_image(src, "src");
  src.mipmaps = 1;
  raylibr_check_number(src_rec, "src_rec");
  raylibr_check_number(position, "position");
  Rectangle dst_rec = {position.x, position.y, src_rec.width, src_rec.height};
  if (!raylibr_image_visible(dst_ptr, src, src_rec, dst_rec)) return;
  return ImageDrawImageRec(dst_ptr, src, src_rec, position, tint);
}

// [[Rcpp::export]]
void image_draw_image_pro_(SEXP dst, Image src, Rectangle src_rec, Rectangle dst_rec, Vector2 origin, float rotation, Color tint) {
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_image(src, "src");
  src.mipmaps = 1;
  raylibr_check_number(src_rec, "src_rec");
  raylibr_check_number(dst_rec, "dst_rec");
  raylibr_check_number(origin, "origin");
  raylibr_check_number(rotation, "rotation");
  if (!raylibr_image_visible(dst_ptr, src, src_rec, dst_rec)) return;
  return ImageDrawImagePro(dst_ptr, src, src_rec, dst_rec, origin, rotation, tint);
}

// [[Rcpp::export]]
void image_draw_text_(SEXP dst, const char * text, int pos_x, int pos_y, int font_size, Color color) {
  raylibr_require_window("image_draw_text");
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(pos_x, "pos_x");
  raylibr_check_number(pos_y, "pos_y");
  raylibr_check_number(font_size, "font_size");
  if (font_size < 1) stop("`font_size` must be at least 1.");
  return ImageDrawText(dst_ptr, text, pos_x, pos_y, font_size, color);
}

// [[Rcpp::export]]
void image_draw_text_ex_(SEXP dst, Font font, const char * text, Vector2 position, float font_size, float spacing, Color tint) {
  raylibr_require_window("image_draw_text_ex");
  Image *dst_ptr = raylibr_image_ptr(dst, "dst");
  raylibr_check_number(position, "position");
  raylibr_check_number(font_size, "font_size");
  raylibr_check_number(spacing, "spacing");
  raylibr_check_text(font, text, font_size, spacing);
  return ImageDrawTextEx(dst_ptr, font, text, position, font_size, spacing, tint);
}

// [[Rcpp::export]]
Texture2D load_texture_(const char * file_name) {
  raylibr_require_window("load_texture");
  return LoadTexture(file_name);
}

// [[Rcpp::export]]
Texture2D load_texture_from_image_(Image image) {
  raylibr_require_window("load_texture_from_image");
  return LoadTextureFromImage(image);
}

// [[Rcpp::export]]
RenderTexture2D load_render_texture_(int width, int height) {
  raylibr_require_window("load_render_texture");
  return LoadRenderTexture(width, height);
}

// [[Rcpp::export]]
RenderTexture2D load_render_texture_ex_(int width, int height, int format) {
  raylibr_require_window("load_render_texture_ex");
  return LoadRenderTextureEx(width, height, format);
}

// [[Rcpp::export]]
bool is_texture_valid_(Texture2D texture) {
  return IsTextureValid(texture);
}

// [[Rcpp::export]]
void unload_texture_(Texture2D texture) {
  raylibr_require_window("unload_texture");
  return UnloadTexture(texture);
}

// [[Rcpp::export]]
bool is_render_texture_valid_(RenderTexture2D target) {
  return IsRenderTextureValid(target);
}

// [[Rcpp::export]]
void unload_render_texture_(RenderTexture2D target) {
  raylibr_require_window("unload_render_texture");
  return UnloadRenderTexture(target);
}

// [[Rcpp::export]]
void set_texture_filter_(Texture2D texture, int filter) {
  raylibr_require_window("set_texture_filter");
  return SetTextureFilter(texture, filter);
}

// [[Rcpp::export]]
void set_texture_wrap_(Texture2D texture, int wrap) {
  raylibr_require_window("set_texture_wrap");
  return SetTextureWrap(texture, wrap);
}

// [[Rcpp::export]]
bool color_is_equal_(Color col1, Color col2) {
  return ColorIsEqual(col1, col2);
}

// [[Rcpp::export]]
int color_to_int_(Color color) {
  return ColorToInt(color);
}

// [[Rcpp::export]]
Vector4 color_normalize_(Color color) {
  return ColorNormalize(color);
}

// [[Rcpp::export]]
Color color_from_normalized_(Vector4 normalized) {
  return ColorFromNormalized(normalized);
}

// [[Rcpp::export]]
Vector3 color_to_hsv_(Color color) {
  return ColorToHSV(color);
}

// [[Rcpp::export]]
Color color_from_hsv_(float hue, float saturation, float value) {
  return ColorFromHSV(hue, saturation, value);
}

// [[Rcpp::export]]
Color color_tint_(Color color, Color tint) {
  return ColorTint(color, tint);
}

// [[Rcpp::export]]
Color color_brightness_(Color color, float factor) {
  return ColorBrightness(color, factor);
}

// [[Rcpp::export]]
Color color_contrast_(Color color, float contrast) {
  return ColorContrast(color, contrast);
}

// [[Rcpp::export]]
Color color_alpha_(Color color, float alpha) {
  return ColorAlpha(color, alpha);
}

// [[Rcpp::export]]
Color color_alpha_blend_(Color dst, Color src, Color tint) {
  return ColorAlphaBlend(dst, src, tint);
}

// [[Rcpp::export]]
Color color_lerp_(Color color1, Color color2, float factor) {
  return ColorLerp(color1, color2, factor);
}

// [[Rcpp::export]]
void image_draw_pixel_vectorized_(SEXP dst, NumericVector pos_x, NumericVector pos_y, List color) {
  for (int i = 0; i < pos_x.length(); i++) {
    image_draw_pixel_(dst, raylibr_as_int(pos_x[i], "pos_x"), raylibr_as_int(pos_y[i], "pos_y"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_pixel_v_vectorized_(SEXP dst, NumericMatrix position, List color) {
  for (int i = 0; i < position.nrow(); i++) {
    image_draw_pixel_v_(dst, Vector2{as<float>(wrap(position(i,0))), as<float>(wrap(position(i,1)))}, as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_line_vectorized_(SEXP dst, NumericVector start_pos_x, NumericVector start_pos_y, NumericVector end_pos_x, NumericVector end_pos_y, List color) {
  for (int i = 0; i < start_pos_x.length(); i++) {
    image_draw_line_(dst, raylibr_as_int(start_pos_x[i], "start_pos_x"), raylibr_as_int(start_pos_y[i], "start_pos_y"), raylibr_as_int(end_pos_x[i], "end_pos_x"), raylibr_as_int(end_pos_y[i], "end_pos_y"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_line_v_vectorized_(SEXP dst, NumericMatrix start, NumericMatrix end, List color) {
  for (int i = 0; i < start.nrow(); i++) {
    image_draw_line_v_(dst, Vector2{as<float>(wrap(start(i,0))), as<float>(wrap(start(i,1)))}, Vector2{as<float>(wrap(end(i,0))), as<float>(wrap(end(i,1)))}, as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_line_ex_vectorized_(SEXP dst, NumericMatrix start, NumericMatrix end, NumericVector thick, List color) {
  for (int i = 0; i < start.nrow(); i++) {
    image_draw_line_ex_(dst, Vector2{as<float>(wrap(start(i,0))), as<float>(wrap(start(i,1)))}, Vector2{as<float>(wrap(end(i,0))), as<float>(wrap(end(i,1)))}, raylibr_as_int(thick[i], "thick"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_triangle_vectorized_(SEXP dst, NumericMatrix v1, NumericMatrix v2, NumericMatrix v3, List color) {
  for (int i = 0; i < v1.nrow(); i++) {
    image_draw_triangle_(dst, Vector2{as<float>(wrap(v1(i,0))), as<float>(wrap(v1(i,1)))}, Vector2{as<float>(wrap(v2(i,0))), as<float>(wrap(v2(i,1)))}, Vector2{as<float>(wrap(v3(i,0))), as<float>(wrap(v3(i,1)))}, as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_triangle_gradient_vectorized_(SEXP dst, NumericMatrix v1, NumericMatrix v2, NumericMatrix v3, List c1, List c2, List c3) {
  for (int i = 0; i < v1.nrow(); i++) {
    image_draw_triangle_gradient_(dst, Vector2{as<float>(wrap(v1(i,0))), as<float>(wrap(v1(i,1)))}, Vector2{as<float>(wrap(v2(i,0))), as<float>(wrap(v2(i,1)))}, Vector2{as<float>(wrap(v3(i,0))), as<float>(wrap(v3(i,1)))}, as<Color>(c1[i]), as<Color>(c2[i]), as<Color>(c3[i]));
  }
}

// [[Rcpp::export]]
void image_draw_triangle_lines_vectorized_(SEXP dst, NumericMatrix v1, NumericMatrix v2, NumericMatrix v3, List color) {
  for (int i = 0; i < v1.nrow(); i++) {
    image_draw_triangle_lines_(dst, Vector2{as<float>(wrap(v1(i,0))), as<float>(wrap(v1(i,1)))}, Vector2{as<float>(wrap(v2(i,0))), as<float>(wrap(v2(i,1)))}, Vector2{as<float>(wrap(v3(i,0))), as<float>(wrap(v3(i,1)))}, as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_vectorized_(SEXP dst, NumericVector pos_x, NumericVector pos_y, NumericVector width, NumericVector height, List color) {
  for (int i = 0; i < pos_x.length(); i++) {
    image_draw_rectangle_(dst, raylibr_as_int(pos_x[i], "pos_x"), raylibr_as_int(pos_y[i], "pos_y"), raylibr_as_int(width[i], "width"), raylibr_as_int(height[i], "height"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_v_vectorized_(SEXP dst, NumericMatrix position, NumericMatrix size, List color) {
  for (int i = 0; i < position.nrow(); i++) {
    image_draw_rectangle_v_(dst, Vector2{as<float>(wrap(position(i,0))), as<float>(wrap(position(i,1)))}, Vector2{as<float>(wrap(size(i,0))), as<float>(wrap(size(i,1)))}, as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_rec_vectorized_(SEXP dst, List rec, List color) {
  for (int i = 0; i < rec.length(); i++) {
    image_draw_rectangle_rec_(dst, as<Rectangle>(rec[i]), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_pro_vectorized_(SEXP dst, List rec, NumericMatrix origin, NumericVector rotation, List color) {
  for (int i = 0; i < rec.length(); i++) {
    image_draw_rectangle_pro_(dst, as<Rectangle>(rec[i]), Vector2{as<float>(wrap(origin(i,0))), as<float>(wrap(origin(i,1)))}, (float)rotation[i], as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_lines_vectorized_(SEXP dst, NumericVector pos_x, NumericVector pos_y, NumericVector width, NumericVector height, List color) {
  for (int i = 0; i < pos_x.length(); i++) {
    image_draw_rectangle_lines_(dst, raylibr_as_int(pos_x[i], "pos_x"), raylibr_as_int(pos_y[i], "pos_y"), raylibr_as_int(width[i], "width"), raylibr_as_int(height[i], "height"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_lines_ex_vectorized_(SEXP dst, List rec, NumericVector thick, List color) {
  for (int i = 0; i < rec.length(); i++) {
    image_draw_rectangle_lines_ex_(dst, as<Rectangle>(rec[i]), raylibr_as_int(thick[i], "thick"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_rectangle_gradient_ex_vectorized_(SEXP dst, List rec, List col1, List col2, List col3, List col4) {
  for (int i = 0; i < rec.length(); i++) {
    image_draw_rectangle_gradient_ex_(dst, as<Rectangle>(rec[i]), as<Color>(col1[i]), as<Color>(col2[i]), as<Color>(col3[i]), as<Color>(col4[i]));
  }
}

// [[Rcpp::export]]
void image_draw_circle_vectorized_(SEXP dst, NumericVector center_x, NumericVector center_y, NumericVector radius, List color) {
  for (int i = 0; i < center_x.length(); i++) {
    image_draw_circle_(dst, raylibr_as_int(center_x[i], "center_x"), raylibr_as_int(center_y[i], "center_y"), raylibr_as_int(radius[i], "radius"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_circle_v_vectorized_(SEXP dst, NumericMatrix center, NumericVector radius, List color) {
  for (int i = 0; i < center.nrow(); i++) {
    image_draw_circle_v_(dst, Vector2{as<float>(wrap(center(i,0))), as<float>(wrap(center(i,1)))}, raylibr_as_int(radius[i], "radius"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_circle_lines_vectorized_(SEXP dst, NumericVector center_x, NumericVector center_y, NumericVector radius, List color) {
  for (int i = 0; i < center_x.length(); i++) {
    image_draw_circle_lines_(dst, raylibr_as_int(center_x[i], "center_x"), raylibr_as_int(center_y[i], "center_y"), raylibr_as_int(radius[i], "radius"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_circle_lines_v_vectorized_(SEXP dst, NumericMatrix center, NumericVector radius, List color) {
  for (int i = 0; i < center.nrow(); i++) {
    image_draw_circle_lines_v_(dst, Vector2{as<float>(wrap(center(i,0))), as<float>(wrap(center(i,1)))}, raylibr_as_int(radius[i], "radius"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_circle_gradient_vectorized_(SEXP dst, NumericMatrix center, NumericVector radius, List inner, List outer) {
  for (int i = 0; i < center.nrow(); i++) {
    image_draw_circle_gradient_(dst, Vector2{as<float>(wrap(center(i,0))), as<float>(wrap(center(i,1)))}, (float)radius[i], as<Color>(inner[i]), as<Color>(outer[i]));
  }
}

// [[Rcpp::export]]
void image_draw_image_vectorized_(SEXP dst, List src, NumericVector pos_x, NumericVector pos_y, List tint) {
  for (int i = 0; i < pos_x.length(); i++) {
    image_draw_image_(dst, as<Image>(src[i]), raylibr_as_int(pos_x[i], "pos_x"), raylibr_as_int(pos_y[i], "pos_y"), as<Color>(tint[i]));
  }
}

// [[Rcpp::export]]
void image_draw_image_ex_vectorized_(SEXP dst, List src, NumericMatrix position, NumericVector rotation, NumericVector scale, List tint) {
  for (int i = 0; i < position.nrow(); i++) {
    image_draw_image_ex_(dst, as<Image>(src[i]), Vector2{as<float>(wrap(position(i,0))), as<float>(wrap(position(i,1)))}, (float)rotation[i], (float)scale[i], as<Color>(tint[i]));
  }
}

// [[Rcpp::export]]
void image_draw_image_rec_vectorized_(SEXP dst, List src, List src_rec, NumericMatrix position, List tint) {
  for (int i = 0; i < src_rec.length(); i++) {
    image_draw_image_rec_(dst, as<Image>(src[i]), as<Rectangle>(src_rec[i]), Vector2{as<float>(wrap(position(i,0))), as<float>(wrap(position(i,1)))}, as<Color>(tint[i]));
  }
}

// [[Rcpp::export]]
void image_draw_image_pro_vectorized_(SEXP dst, List src, List src_rec, List dst_rec, NumericMatrix origin, NumericVector rotation, List tint) {
  for (int i = 0; i < src_rec.length(); i++) {
    image_draw_image_pro_(dst, as<Image>(src[i]), as<Rectangle>(src_rec[i]), as<Rectangle>(dst_rec[i]), Vector2{as<float>(wrap(origin(i,0))), as<float>(wrap(origin(i,1)))}, (float)rotation[i], as<Color>(tint[i]));
  }
}

// [[Rcpp::export]]
void image_draw_text_vectorized_(SEXP dst, CharacterVector text, NumericVector pos_x, NumericVector pos_y, NumericVector font_size, List color) {
  raylibr_require_window("image_draw_text");
  for (int i = 0; i < text.length(); i++) {
    image_draw_text_(dst, Rcpp::as<std::string>(text[i]).c_str(), raylibr_as_int(pos_x[i], "pos_x"), raylibr_as_int(pos_y[i], "pos_y"), raylibr_as_int(font_size[i], "font_size"), as<Color>(color[i]));
  }
}

// [[Rcpp::export]]
void image_draw_text_ex_vectorized_(SEXP dst, List font, CharacterVector text, NumericMatrix position, NumericVector font_size, NumericVector spacing, List tint) {
  raylibr_require_window("image_draw_text_ex");
  for (int i = 0; i < font.length(); i++) {
    image_draw_text_ex_(dst, as<Font>(font[i]), Rcpp::as<std::string>(text[i]).c_str(), Vector2{as<float>(wrap(position(i,0))), as<float>(wrap(position(i,1)))}, (float)font_size[i], (float)spacing[i], as<Color>(tint[i]));
  }
}
