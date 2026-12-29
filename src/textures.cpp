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
Rectangle get_image_alpha_border_(Image image, float threshold) {
  return GetImageAlphaBorder(image, threshold);
}

// [[Rcpp::export]]
Color get_image_color_(Image image, int x, int y) {
  return GetImageColor(image, x, y);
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
