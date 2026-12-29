#include "../inst/include/raylibr_types.h"
#include <raymath.h>
#include <rlgl.h>
#include <rcamera.h>
#include <raygui.h>

#include <Rcpp.h>
using namespace Rcpp;
#undef DEG2RAD

#ifndef __RAYLIBRH__
#define __RAYLIBRH__

extern std::map<Rcpp::String, Color> rcolors;

// Functions that need an OpenGL context crash R when no window is open, so
// stop with an R error instead. fn is the R function name.
inline void raylibr_require_window(const char *fn) {
  if (!IsWindowReady()) {
    std::string msg = std::string("`") + fn + "()` needs an open window. Call `init_window()` first.";
    throw Rcpp::exception(msg.c_str(), false);
  }
}

// Checks for the functions that change an image in place (see image_checks.cpp)
void raylibr_check_image(const Image& image, const char* name);
Image* raylibr_image_ptr(SEXP x, const char* name, bool keep_mipmaps = false);
void raylibr_drop_display_size(SEXP x);
void raylibr_check_number(int x, const char* name);
void raylibr_check_number(float x, const char* name);
void raylibr_check_number(const Vector2& x, const char* name);
void raylibr_check_number(const Rectangle& x, const char* name);
int raylibr_as_int(double x, const char* name);
void raylibr_check_size(const Image* image, double width, double height);
void raylibr_check_pot(const Image* image);
void raylibr_check_rotate(const Image* image);
void raylibr_check_mipmaps(const Image* image);
void raylibr_check_canvas(const Image* image, int width, int height, int offset_x, int offset_y);
Rectangle raylibr_check_crop(const Image* image, Rectangle crop);
void raylibr_check_format(const Image* image, int format);
void raylibr_check_blur(const Image* image, int blur_size);
void raylibr_check_dither(int r, int g, int b, int a);
void raylibr_check_text(Font font, const char* text, float font_size, float spacing);
bool raylibr_image_visible(const Image* dst, const Image& src, Rectangle src_rec, Rectangle dst_rec);

#endif // __RAYLIBRH__
