#include "json_fmt.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

/* Helper to append string to a dynamic buffer */
struct buffer {
    char *data;
    size_t len;
    size_t cap;
};

static void buffer_init(struct buffer *b) {
    b->cap = 1024;
    b->data = malloc(b->cap);
    b->len = 0;
    if (b->data) b->data[0] = '\0';
}

static void buffer_append(struct buffer *b, const char *str) {
    if (!b->data || !str) return;
    size_t str_len = strlen(str);
    while (b->len + str_len + 1 > b->cap) {
        b->cap *= 2;
        char *new_data = realloc(b->data, b->cap);
        if (!new_data) return; /* Allocation fail */
        b->data = new_data;
    }
    strcpy(b->data + b->len, str);
    b->len += str_len;
}

static void buffer_append_char(struct buffer *b, char c) {
    char str[2] = {c, '\0'};
    buffer_append(b, str);
}

static void buffer_free(struct buffer *b) {
    free(b->data);
}

/* Simple tokenizer/parser state */
typedef enum {
    TOKEN_START,
    TOKEN_KEY,
    TOKEN_STRING,
    TOKEN_NUMBER,
    TOKEN_BOOLEAN,
    TOKEN_NULL,
    TOKEN_STRUCTURAL
} TokenType;

char *json_format(const char *json_str, int use_colors) {
    if (!json_str) return NULL;

    struct buffer out;
    buffer_init(&out);
    if (!out.data) return NULL;

    const char *p = json_str;
    int indent_level = 0;
    int in_string = 0;
    int is_escaped = 0;
    
    // Naive heuristic to guess if we are expecting a key or value
    // This is a simplified formatter that relies on the structure usually being valid
    int expecting_key = 0; 
    
    /* We will iterate and try to be smart about what we are printing */
    
    while (*p) {
        char c = *p;

        if (in_string) {
            if (c == '"' && !is_escaped) {
                in_string = 0;
                buffer_append_char(&out, c);
                if (use_colors) buffer_append(&out, COLOR_RESET);
            } else {
                if (c == '\\' && !is_escaped) {
                    is_escaped = 1;
                } else {
                    is_escaped = 0;
                }
                buffer_append_char(&out, c);
            }
        } else {
            /* Not in string */
            switch (c) {
                case '{':
                case '[':
                    buffer_append_char(&out, c);
                    buffer_append_char(&out, '\n');
                    indent_level++;
                    for (int i=0; i<indent_level; i++) buffer_append(&out, "    ");
                    expecting_key = (c == '{');
                    break;
                case '}':
                case ']':
                    buffer_append_char(&out, '\n');
                    indent_level--;
                    for (int i=0; i<indent_level; i++) buffer_append(&out, "    ");
                    buffer_append_char(&out, c);
                    expecting_key = 0;
                    break;
                case ',':
                    buffer_append_char(&out, c);
                    buffer_append_char(&out, '\n');
                    for (int i=0; i<indent_level; i++) buffer_append(&out, "    ");
                    expecting_key = 1; // After comma in object, usually a key
                    // But if we are in an array, it's a value, but our logic for strings handles it
                    break;
                case ':':
                    buffer_append(&out, ": ");
                    expecting_key = 0;
                    break;
                case '"':
                    in_string = 1;
                    /* Determine if this is a key or a string value */
                    /* A simplified check: if followed by optional space then ':', it's a key */
                    {
                        const char *lookahead = p + 1;
                        int is_key = 0;
                        /* Skip string content to find closing quote */
                        int la_escaped = 0;
                        while (*lookahead) {
                            if (*lookahead == '"' && !la_escaped) {
                                break;
                            }
                            if (*lookahead == '\\' && !la_escaped) la_escaped = 1;
                            else la_escaped = 0;
                            lookahead++;
                        }
                        
                        if (*lookahead == '"') {
                            lookahead++;
                            while (isspace((unsigned char)*lookahead)) lookahead++;
                            if (*lookahead == ':') is_key = 1;
                        }

                        if (use_colors) {
                            buffer_append(&out, is_key ? COLOR_KEY : COLOR_STRING);
                        }
                    }
                    buffer_append_char(&out, c);
                    break;
                case ' ':
                case '\t':
                case '\r':
                case '\n':
                    /* Skip whitespace outside strings */
                    break;
                default:
                    /* Numbers, booleans, null */
                    if (use_colors) {
                        /* Check what it is */
                        if (c == 't' || c == 'f') buffer_append(&out, COLOR_BOOLEAN);
                        else if (c == 'n') buffer_append(&out, COLOR_NULL);
                        else if (isdigit((unsigned char)c) || c == '-') buffer_append(&out, COLOR_NUMBER);
                    }
                    buffer_append_char(&out, c);
                    /* Read until end of token */
                    while (*(p+1) && !strchr("{},:[] \t\r\n", *(p+1))) {
                        p++;
                        buffer_append_char(&out, *p);
                    }
                    if (use_colors) buffer_append(&out, COLOR_RESET);
                    break;
            }
        }
        p++;
    }

    return out.data;
}
