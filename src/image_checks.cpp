// Checks for the functions that change an image in place (`Image *` in
// Raylib). Raylib checks some arguments itself, but others make it read or
// write outside the image, divide by zero, or leave a broken image behind,
// which crashes R. The wrappers call these first (see image_checks in
// data-raw/generate.R).

#include "raylibr.h"
#include <climits>
#include <cmath>

// The formats up to PIXELFORMAT_UNCOMPRESSED_R16G16B16A16; the ones after it
// are compressed, and Raylib can't change those images
static const int max_format = PIXELFORMAT_UNCOMPRESSED_R16G16B16A16;

void raylibr_check_image(const Image& image, const char* name) {
  if (image.data == NULL || image.width <= 0 || image.height <= 0) {
    Rcpp::stop("`%s` must be an image with pixels. Did it load correctly?", name);
  }
  if (image.format < 1 || image.format > max_format) {
    Rcpp::stop("`%s` must not be in a compressed pixel format.", name);
  }
}

// Raylib changes only the full-size pixels, not the mipmaps, and for most
// changes it replaces the pixels without the mipmaps but keeps their number.
// So the mipmaps are dropped, unless `keep_mipmaps`.
Image* raylibr_image_ptr(SEXP x, const char* name, bool keep_mipmaps) {
  Image* image = Rcpp::XPtr<Image>(x).checked_get();
  raylibr_check_image(*image, name);
  if (!keep_mipmaps) image->mipmaps = 1;
  return image;
}

// A screenshot has the size to show it at in R Markdown, which no longer fits
// when the size of the image changes
void raylibr_drop_display_size(SEXP x) {
  Rf_setAttrib(x, Rf_install("display_size"), R_NilValue);
}

// With missing or very large numbers, Raylib's integers overflow and its loops
// take forever
static void check_number(double x, const char* name) {
  if (!(std::fabs(x) <= 1e6)) Rcpp::stop("`%s` must be between -1,000,000 and 1,000,000.", name);
}
void raylibr_check_number(int x, const char* name) { check_number(x, name); }
void raylibr_check_number(float x, const char* name) { check_number(x, name); }
int raylibr_as_int(double x, const char* name) {
  check_number(x, name);
  return (int)x;
}
void raylibr_check_number(const Vector2& x, const char* name) {
  check_number(x.x, name);
  check_number(x.y, name);
}
void raylibr_check_number(const Rectangle& x, const char* name) {
  check_number(x.x, name);
  check_number(x.y, name);
  check_number(x.width, name);
  check_number(x.height, name);
}

// Raylib computes the number of bytes of an image as an int
static void check_size(double width, double height, int format) {
  if (width < 1 || height < 1) Rcpp::stop("The new width and height must be at least 1.");
  double bytes = std::fmax(GetPixelDataSize(1, 1, format), 4);  // At least 4: RGBA in between
  if (width * height * bytes > INT_MAX) Rcpp::stop("The new image would be too large.");
}
void raylibr_check_size(const Image* image, double width, double height) {
  check_size(width, height, image->format);
}

void raylibr_check_pot(const Image* image) {
  check_size(std::exp2(std::ceil(std::log2(image->width))),
             std::exp2(std::ceil(std::log2(image->height))), image->format);
}

void raylibr_check_rotate(const Image* image) {
  // Rotated, both sides are at most as long as the diagonal
  double side = std::hypot(image->width, image->height);
  check_size(side, side, image->format);
}

void raylibr_check_mipmaps(const Image* image) {
  check_size(2.0 * image->width, image->height, image->format);  // The mipmaps add less than this
}

void raylibr_check_canvas(const Image* image, int width, int height, int offset_x, int offset_y) {
  raylibr_check_size(image, width, height);
  if (offset_x >= width || offset_y >= height ||
      (double)offset_x + image->width <= 0 || (double)offset_y + image->height <= 0) {
    Rcpp::stop("`offset_x` and `offset_y` must leave part of the image on the canvas.");
  }
}

// The whole pixels of `crop` that are in the image
Rectangle raylibr_check_crop(const Image* image, Rectangle crop) {
  double x1 = std::fmax(std::trunc(crop.x), 0), y1 = std::fmax(std::trunc(crop.y), 0);
  double x2 = std::fmin(std::trunc((double)crop.x + crop.width), image->width);
  double y2 = std::fmin(std::trunc((double)crop.y + crop.height), image->height);
  if (x2 - x1 < 1 || y2 - y1 < 1) Rcpp::stop("`crop` must contain part of the image.");
  return Rectangle{(float)x1, (float)y1, (float)(x2 - x1), (float)(y2 - y1)};
}

void raylibr_check_format(const Image* image, int format) {
  if (format < 1 || format > max_format) {
    Rcpp::stop("`new_format` must be an uncompressed pixel format (1 to %d).", max_format);
  }
  check_size(image->width, image->height, format);
}

void raylibr_check_blur(const Image* image, int blur_size) {
  if (blur_size < 0 || blur_size > image->width || blur_size > image->height) {
    Rcpp::stop("`blur_size` must be between 0 and the width and height of the image.");
  }
}

void raylibr_check_dither(int r, int g, int b, int a) {
  bool ok = (r == 5 && g == 6 && b == 5 && a == 0) || (r == 5 && g == 5 && b == 5 && a == 1) ||
            (r == 4 && g == 4 && b == 4 && a == 4);
  if (!ok) Rcpp::stop("The numbers of bits must be 5, 6, 5, 0 or 5, 5, 5, 1 or 4, 4, 4, 4.");
}

// Raylib first makes an image of the text at the font's own size
void raylibr_check_text(Font font, const char* text, float font_size, float spacing) {
  if (font_size < 1) Rcpp::stop("`font_size` must be at least 1.");
  if (text == NULL || text[0] == '\0') return;
  Vector2 size = MeasureTextEx(font, text, (float)font.baseSize, spacing);
  if (size.x < 1 || size.y < 1) {
    Rcpp::stop("The text has no width or height with this font and `spacing`.");
  }
  double scale = std::fmax(font_size / font.baseSize, 1);
  check_size(size.x * scale, size.y * scale, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8);
}

// Whether drawing `src_rec` of `src` to `dst_rec` changes any pixel of `dst`.
// If not, Raylib must not be called.
bool raylibr_image_visible(const Image* dst, const Image& src, Rectangle src_rec, Rectangle dst_rec) {
  if (src_rec.width < 1 || src_rec.height < 1 || dst_rec.width < 1 || dst_rec.height < 1) {
    Rcpp::stop("The width and height to draw must be at least 1.");
  }
  check_size(dst_rec.width, dst_rec.height, src.format);
  // The part of the source rectangle inside the source image
  double sw = std::fmin((double)src_rec.x + src_rec.width, src.width) - std::fmax(src_rec.x, 0);
  double sh = std::fmin((double)src_rec.y + src_rec.height, src.height) - std::fmax(src_rec.y, 0);
  if (sw < 1 || sh < 1) return false;
  return dst_rec.x < dst->width && dst_rec.y < dst->height &&
         (double)dst_rec.x + dst_rec.width > 0 && (double)dst_rec.y + dst_rec.height > 0;
}
