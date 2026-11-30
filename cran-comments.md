## Resubmission

This is a resubmission of 6.0.6. Thank you for the review. We addressed
each point:

* **Title.** The title no longer starts with "R". It is now "Wrapper for
  'raylib', a Simple Library for Video Game Programming" (65 characters),
  and 'raylib' is spelled in lowercase, as the library spells itself.

* **\value.** Every help page of a function now has a \value section that
  gives the structure of the result (type, length, or class) and what it
  means, e.g. "A single integer: the width of the current screen (window) in
  pixels" or "An object of class `texture` ... Free it with unload_texture()
  when it is no longer needed". Functions that are called for their side
  effects say "No return value, called for the side effect of ...". The
  only pages without \value are the package page and the 30 pages that
  document enum lists (data objects, with \format).

* **`:::` in examples.** `has_display()`, which the examples use to decide
  whether they may open a window, is now exported and documented, and the
  examples call it without `:::`.

* **`if (FALSE)`.** No example is wrapped in `if (FALSE)` or `\dontrun{}`
  any more. Every example is a runnable toy example:
  * Examples that need no window run unconditionally, also on CRAN (for
    example the raymath, text, file and color functions; files are only
    written to `tempdir()`).
  * Examples that open a window (an OpenGL context) or an audio device run
    when `has_display()` is `TRUE`: in interactive sessions with a display,
    and when the environment variable `RAYLIBR_GL` is `"true"`. Our CI sets
    it after starting a virtual display or software OpenGL, so `R CMD check`
    there runs all of these examples. On CRAN's check machines they are
    skipped, as there is no display.
  * Ten examples are conditioned on `interactive()`: eight would disturb
    the user's desktop (opening a browser, reading or overwriting the
    clipboard, going fullscreen or borderless, switching monitors, moving
    the mouse pointer), `run_game_loop()` runs until the user closes the
    window, and `raylibr_resource()` downloads the demo files.
  * One example, of `load_font_ex()`, needs a TrueType font file, which is
    downloaded from the package's GitHub repository on first use. It is in
    `\donttest{}`, with a comment, in addition to `has_display()`.
  * All examples run in well under 5 seconds.

  Placeholder file names ("file.png", "sound.wav") were replaced by
  generated images, meshes and fonts, temporary files, and a short sound
  in `inst/extdata/beep.wav` (11 KB, created by us).

  Ten functions whose arguments cannot be created from R (model animations,
  VR configurations, automation event recording) and two that would break
  the OpenGL state of the window (`rl_gl_init()`, `rl_gl_close()`) are no
  longer exported, as no meaningful example is possible.

* **`<<-`.** The package's functions never used `<<-`, but the Tetris demo
  (`demo/tetris.R`, `inst/examples/tetris.R`) did. It now keeps its state
  in an environment. The examples that need state between frames do the
  same.

## Previous resubmission (6.0.6)

In 6.0.5, the Debian pre-test reported "LaTeX
errors when creating PDF version" (with no errors listed) and a leftover
`raylibr-manual.tex`.

The cause was not a LaTeX error. The "See also" lists of the 894 help
pages made LaTeX report thousands of overfull lines (16 MB of texi2dvi
output), and `R CMD Rd2pdf` passes that output to a single `message()`
call, which failed with "C stack usage is too close to the limit". We
reproduced this in a Debian container (R 4.6.2, TeX Live).

In 6.0.6 these lists are shown in HTML and text help only, and the PDF
manual gets a one-line note instead. The same Debian setup now produces
87 KB of texi2dvi output and builds the manual on the first attempt.

## Submission

This is a new submission.

raylibr wraps raylib (<https://www.raylib.com/>), a C library for games and
interactive graphics, giving R functions for 2D/3D drawing, input, audio and
GUI controls.

## Bundled code

* raylib 6.0 is bundled as `inst/raylib-6.0-minimal.tar.gz` and compiled
  during installation with R's compiler and flags (`CC`, `AR`, `CFLAGS`,
  `CPICFLAGS`). It is the official 6.0 release without window backends and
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
  example downloads a file (see above); no test does.

## Test environments

* GitHub Actions: macOS (R release), Windows (R release), Ubuntu (R release
  and R-devel). Windows and Ubuntu run all examples and tests, including
  those that open a window or an audio device, with software OpenGL (Mesa
  llvmpipe / Xvfb) and without a sound card.
* R-hub: linux (R-devel), macos-arm64 (R-devel), windows (R-devel), gcc16,
  clang23, clang-ubsan, gcc-asan, lto, nosuggests.
* win-builder: R-devel (2026-11-17 r90926 ucrt) and R-release (4.6.2).
* Local: macOS (R 4.5.1), `R CMD check --as-cran --run-donttest` with all
  examples enabled, including the PDF and HTML manual (HTML Tidy 5.8.0).

## R CMD check results

0 errors | 0 warnings | 1 note

* This is a new submission.

All R-hub platforms, including the sanitizer builds (clang-ubsan, gcc-asan),
report Status: OK.

win-builder (R-devel and R-release) reports 1 NOTE, "New submission", and
nothing else; "checking PDF version of manual" is OK on both.
