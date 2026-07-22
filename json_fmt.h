#ifndef JSON_FMT_H
#define JSON_FMT_H

#include <stddef.h>

/* ANSI Color codes */
#define COLOR_RESET       "\x1b[0m"
#define COLOR_BOLD        "\x1b[1m"
#define COLOR_BLACK       "\x1b[30m"
#define COLOR_RED         "\x1b[31m"
#define COLOR_GREEN       "\x1b[32m"
#define COLOR_YELLOW      "\x1b[33m"
#define COLOR_BLUE        "\x1b[34m"
#define COLOR_MAGENTA     "\x1b[35m"
#define COLOR_CYAN        "\x1b[36m"
#define COLOR_WHITE       "\x1b[37m"

/* Default color scheme (matches httpie) */
#define COLOR_KEY         COLOR_BLUE COLOR_BOLD
#define COLOR_STRING      COLOR_GREEN
#define COLOR_NUMBER      COLOR_MAGENTA
#define COLOR_BOOLEAN     COLOR_YELLOW
#define COLOR_NULL        COLOR_YELLOW

/**
 * Pretty print and colorize JSON string.
 * 
 * @param json_str The raw JSON string to format
 * @param use_colors If 1, apply ANSI color codes; if 0, plain text
 * @return Allocated string with formatted JSON (must be freed by caller),
 *         or NULL if parsing failed or memory allocation error.
 *         If json_str is not valid JSON, returns a copy of the original string.
 */
char *json_format(const char *json_str, int use_colors);

#endif /* JSON_FMT_H */
