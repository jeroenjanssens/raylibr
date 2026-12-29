# File Text Replace

Replace text in an existing file, returns 0 on success.

## Usage

``` r
file_text_replace(file_name, search, replacement)
```

## Arguments

- file_name:

  A string.

- search:

  A string.

- replacement:

  A string.

## Value

A single integer: 0 on success (text replaced and file saved), or a
non-zero value on failure.

## Note

This function has been auto-generated from the following Raylib function
definition:

    int FileTextReplace(const char * fileName, const char * search, const char * replacement);

## See also

Other File system:
[`change_directory()`](https://raylibr.jeroenjanssens.com/reference/change_directory.md),
[`directory_exists()`](https://raylibr.jeroenjanssens.com/reference/directory_exists.md),
[`file_copy()`](https://raylibr.jeroenjanssens.com/reference/file_copy.md),
[`file_exists()`](https://raylibr.jeroenjanssens.com/reference/file_exists.md),
[`file_move()`](https://raylibr.jeroenjanssens.com/reference/file_move.md),
[`file_remove()`](https://raylibr.jeroenjanssens.com/reference/file_remove.md),
[`file_rename()`](https://raylibr.jeroenjanssens.com/reference/file_rename.md),
[`file_text_find_index()`](https://raylibr.jeroenjanssens.com/reference/file_text_find_index.md),
[`get_application_directory()`](https://raylibr.jeroenjanssens.com/reference/get_application_directory.md),
[`get_directory_file_count()`](https://raylibr.jeroenjanssens.com/reference/get_directory_file_count.md),
[`get_directory_file_count_ex()`](https://raylibr.jeroenjanssens.com/reference/get_directory_file_count_ex.md),
[`get_directory_path()`](https://raylibr.jeroenjanssens.com/reference/get_directory_path.md),
[`get_file_extension()`](https://raylibr.jeroenjanssens.com/reference/get_file_extension.md),
[`get_file_length()`](https://raylibr.jeroenjanssens.com/reference/get_file_length.md),
[`get_file_mod_time()`](https://raylibr.jeroenjanssens.com/reference/get_file_mod_time.md),
[`get_file_name()`](https://raylibr.jeroenjanssens.com/reference/get_file_name.md),
[`get_file_name_without_ext()`](https://raylibr.jeroenjanssens.com/reference/get_file_name_without_ext.md),
[`get_prev_directory_path()`](https://raylibr.jeroenjanssens.com/reference/get_prev_directory_path.md),
[`get_working_directory()`](https://raylibr.jeroenjanssens.com/reference/get_working_directory.md),
[`is_file_dropped()`](https://raylibr.jeroenjanssens.com/reference/is_file_dropped.md),
[`is_file_extension()`](https://raylibr.jeroenjanssens.com/reference/is_file_extension.md),
[`is_file_hidden()`](https://raylibr.jeroenjanssens.com/reference/is_file_hidden.md),
[`is_file_name_valid()`](https://raylibr.jeroenjanssens.com/reference/is_file_name_valid.md),
[`is_path_absolute()`](https://raylibr.jeroenjanssens.com/reference/is_path_absolute.md),
[`is_path_directory()`](https://raylibr.jeroenjanssens.com/reference/is_path_directory.md),
[`is_path_file()`](https://raylibr.jeroenjanssens.com/reference/is_path_file.md),
[`load_file_text()`](https://raylibr.jeroenjanssens.com/reference/load_file_text.md),
[`make_directory()`](https://raylibr.jeroenjanssens.com/reference/make_directory.md),
[`save_file_text()`](https://raylibr.jeroenjanssens.com/reference/save_file_text.md)

## Examples

``` r
f <- tempfile()
writeLines("hello world", f)
file_text_replace(f, "world", "raylib")
#> [1] 0
readLines(f)
#> [1] "hello raylib"
unlink(f)
```
