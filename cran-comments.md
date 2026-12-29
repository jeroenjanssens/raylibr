## Submission

This is an update that fixes the problems shown on the CRAN check page of
6.0.7, as asked by the CRAN Team (deadline 2027-01-17).

* **valgrind (additional issue).** The invalid reads came from two text
  functions of the bundled raylib, which `text_insert()` and
  `text_insert_alloc()` call. raylibr now bundles raylib 6.2, in which these
  and similar bugs in five other text functions are fixed. The reported
  leaks are fixed too: wrappers now free the strings raylib allocates, and
  the examples unload the images they create. We reproduced the three invalid reads of 6.0.7 with R 4.6.2
  configured with `--with-valgrind-instrumentation=2`. With 6.2.0, the
  examples give 0 errors and no lost memory. The tests give no invalid
  reads or writes, and no memory allocated by raylibr is lost; what is
  reported is allocated by glibc's `dlopen()` and by the cli package.

* **NOTE "Please ensure forceSymbols = TRUE".** The package now calls
  `R_forceSymbols(dll, TRUE)` when its shared library is loaded.

* **New features.** The update to raylib 6.2 adds functions, and raylibr
  now also has raylib's functions that change an image in memory. No
  function or argument was removed.

## Bundled code

* raylib 6.2 is bundled as `inst/raylib-6.2-minimal.tar.gz` and compiled
  during installation with R's compiler and flags (`CC`, `AR`, `CFLAGS`,
  `CPICFLAGS`). It is the official 6.2 release without window backends and
  libraries raylibr does not use (see `data-raw/make_raylib_tarball.R` in
  the repository). Building it needs GNU make, OpenGL and, on Linux, X11
  development libraries, as declared in SystemRequirements. On Linux,
  `configure` checks for the needed X11 extension and OpenGL headers and
  stops with a message naming the missing headers and the packages that
  provide them.
* raylib bundles several libraries (GLFW, miniaudio, stb, dr_libs and
  others). Their authors are listed in Authors@R with role "cph", and each
  library, its license and copyright are listed in `inst/COPYRIGHTS`.
* raylib's log output is routed through `REprintf()`, and raygui's printf
  logging is disabled, so compiled code does not write to stdout.

## Examples, tests and downloads

* Functions that draw or open a window need an OpenGL context. Their
  examples and tests only run in interactive sessions or when the
  environment variable `RAYLIBR_GL` is `"true"` (set on our CI, which has a
  virtual display or software OpenGL). On CRAN they are skipped.
  Examples of functions that need no window run normally.
* The demos (`demo(package = "raylibr")`) use image, font, sound and shader
  files that are not included, to keep the package small.
  `raylibr_resource()` downloads them from the GitHub repository on first
  use into `tools::R_user_dir("raylibr", "cache")`. Only the `load_font_ex()`
  example, which is in `\donttest{}`, downloads a file; no test does.

## Test environments

* GitHub Actions: macOS (R release), Windows (R release), Ubuntu (R release
  and R-devel). Windows and Ubuntu run all examples and tests, including
  those that open a window or an audio device, with software OpenGL.
* Debian testing (aarch64), R 4.6.2 with valgrind instrumentation level 2:
  examples and tests under valgrind.
* Local: macOS, `R CMD check --as-cran`; the PDF manual was built in the
  Debian container.

## R CMD check results

0 errors | 0 warnings | 1 note

* "Days since last update: 4". We know this is soon after 6.0.7, but it
  fixes the problems CRAN asked us to correct.
