/**
 * httpie - HTTP client CLI built on libhttpie
 * HTTPie-inspired command-line interface
 */

#include "httpie.h"
#include "json_fmt.h"
#include "curl.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <stdarg.h>

#define MAX_HEADERS 200
#define MAX_QUERY_PARAMS 100
#define MAX_FORM_ITEMS 100
#define MAX_JSON_ITEMS 100
#define MAX_FILE_SIZE (100 * 1024 * 1024) /* 100MB */

#define CHROME_USER_AGENT "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

typedef enum {
    ITEM_HEADER,
    ITEM_QUERY_PARAM,
    ITEM_FORM_DATA,
    ITEM_JSON_DATA,
    ITEM_FILE_UPLOAD,
    ITEM_RAW_BODY
} item_type_t;

typedef struct {
    item_type_t type;
    char *key;
    char *value;
    char *file_path;
} request_item_t;

typedef struct {
    const char *output_file;
    int use_url_filename;
    const char *cookie_file;
    const char *cookie_jar;
    const char *cookie_string;
    int use_chrome_ua;
    int verbose;
    int follow_redirects;
    long timeout;
    const char *proxy;
    const char *auth;
    int json_mode;
    int form_mode;
    int check_status;
} httpie_options_t;

static int strcasecmp_impl(const char *s1, const char *s2) {
    while (*s1 && *s2) {
        char c1 = tolower((unsigned char)*s1);
        char c2 = tolower((unsigned char)*s2);
        if (c1 != c2) return c1 - c2;
        s1++;
        s2++;
    }
    return tolower((unsigned char)*s1) - tolower((unsigned char)*s2);
}

static int is_url(const char *str) {
    if (!str) return 0;
    return (strncmp(str, "http://", 7) == 0 || strncmp(str, "https://", 8) == 0);
}

static int is_method(const char *str) {
    if (!str) return 0;
    const char *methods[] = {"GET", "POST", "PUT", "DELETE", "PATCH", "HEAD", "OPTIONS", NULL};
    for (int i = 0; methods[i]; i++) {
        if (strcasecmp_impl(str, methods[i]) == 0) return 1;
    }
    return 0;
}

static int is_header(const char *str) {
    if (!str) return 0;
    const char *colon = strchr(str, ':');
    if (!colon) return 0;
    if (colon > str && *(colon - 1) != '=') return 1;
    return 0;
}

static int is_query_param(const char *str) {
    if (!str) return 0;
    const char *eq = strstr(str, "==");
    return (eq != NULL && eq != str);
}

static int is_json_data(const char *str) {
    if (!str) return 0;
    const char *json_sep = strstr(str, ":=");
    return (json_sep != NULL && json_sep != str);
}

static int is_form_data(const char *str) {
    if (!str) return 0;
    const char *eq = strchr(str, '=');
    if (!eq || eq == str) return 0;
    if (eq > str && *(eq - 1) != '=' && *eq != ':') return 1;
    return 0;
}

static int is_file_upload(const char *str) {
    if (!str) return 0;
    const char *at = strchr(str, '@');
    return (at != NULL && at != str);
}

static char *url_encode(const char *str) {
    if (!str) return NULL;
    size_t len = strlen(str);
    char *encoded = malloc(len * 3 + 1);
    if (!encoded) return NULL;
    size_t j = 0;
    for (size_t i = 0; i < len; i++) {
        unsigned char c = (unsigned char)str[i];
        if (isalnum(c) || c == '-' || c == '_' || c == '.' || c == '~') {
            encoded[j++] = c;
        } else {
            sprintf(encoded + j, "%%%02X", c);
            j += 3;
        }
    }
    encoded[j] = '\0';
    return encoded;
}

static char *read_file(const char *filename, size_t *file_size) {
    FILE *file = fopen(filename, "rb");
    if (!file) return NULL;
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    fseek(file, 0, SEEK_SET);
    if (size < 0 || size > (long)MAX_FILE_SIZE) {
        fclose(file);
        return NULL;
    }
    char *content = malloc((size_t)size);
    if (!content) {
        fclose(file);
        return NULL;
    }
    size_t read = fread(content, 1, (size_t)size, file);
    fclose(file);
    if (file_size) *file_size = read;
    return content;
}

static char *extract_filename(const char *url) {
    const char *last_slash = strrchr(url, '/');
    if (!last_slash) return NULL;
    const char *filename = last_slash + 1;
    if (!filename || *filename == '\0') return NULL;
    char *query = strchr(filename, '?');
    size_t len = query ? (size_t)(query - filename) : strlen(filename);
    if (len == 0) return NULL;
    char *result = malloc(len + 1);
    if (result) {
        strncpy(result, filename, len);
        result[len] = '\0';
    }
    return result;
}

static char *build_query_string(char **params, int param_count) {
    if (!params || param_count == 0) return NULL;
    size_t total_len = 1;
    char **encoded_params = malloc((size_t)param_count * sizeof(char*));
    if (!encoded_params) return NULL;
    for (int i = 0; i < param_count; i++) {
        const char *param = params[i];
        const char *eq = strstr(param, "==");
        if (!eq) {
            eq = strchr(param, '=');
            if (!eq) continue;
        } else {
            eq++;
        }
        size_t key_len = (size_t)(eq - param - (strstr(param, "==") ? 1 : 0));
        char *key = malloc(key_len + 1);
        strncpy(key, param, key_len);
        key[key_len] = '\0';
        const char *value = eq + 1;
        char *enc_key = url_encode(key);
        char *enc_value = url_encode(value);
        free(key);
        if (enc_key && enc_value) {
            size_t len = strlen(enc_key) + strlen(enc_value) + 2;
            encoded_params[i] = malloc(len);
            if (encoded_params[i]) {
                sprintf(encoded_params[i], "%s=%s", enc_key, enc_value);
                total_len += len;
            }
            free(enc_key);
            free(enc_value);
        }
    }
    char *query = malloc(total_len);
    if (!query) {
        for (int i = 0; i < param_count; i++) {
            if (encoded_params[i]) free(encoded_params[i]);
        }
        free(encoded_params);
        return NULL;
    }
    query[0] = '\0';
    for (int i = 0; i < param_count; i++) {
        if (encoded_params[i]) {
            if (query[0] != '\0') strcat(query, "&");
            strcat(query, encoded_params[i]);
            free(encoded_params[i]);
        }
    }
    free(encoded_params);
    return query;
}

static char *build_form_data(char **form_items, int form_count) {
    return build_query_string(form_items, form_count);
}

static char *build_json_data(char **json_items, int json_count) {
    if (!json_items || json_count == 0) return NULL;
    size_t total_len = 3;
    char *json = malloc(total_len);
    if (!json) return NULL;
    strcpy(json, "{");
    for (int i = 0; i < json_count; i++) {
        const char *item = json_items[i];
        const char *sep = strstr(item, ":=");
        if (!sep) continue;
        size_t key_len = (size_t)(sep - item);
        char *key = malloc(key_len + 1);
        strncpy(key, item, key_len);
        key[key_len] = '\0';
        const char *value = sep + 2;
        if (i > 0) {
            size_t new_len = strlen(json) + 1;
            json = realloc(json, new_len + 1);
            strcat(json, ",");
        }
        char *json_item = malloc(strlen(key) + strlen(value) + 10);
        sprintf(json_item, "\"%s\":%s", key, value);
        free(key);
        size_t new_len = strlen(json) + strlen(json_item) + 1;
        json = realloc(json, new_len + 1);
        strcat(json, json_item);
        free(json_item);
    }
    strcat(json, "}");
    return json;
}

static char *append_query_to_url(const char *url, const char *query) {
    if (!query || strlen(query) == 0) {
        char *result = malloc(strlen(url) + 1);
        if (result) strcpy(result, url);
        return result;
    }
    char *result = malloc(strlen(url) + strlen(query) + 2);
    if (!result) return NULL;
    strcpy(result, url);
    if (strchr(url, '?')) {
        strcat(result, "&");
    } else {
        strcat(result, "?");
    }
    strcat(result, query);
    return result;
}

static int save_response_to_file(httpie_response_t *response, const char *filename) {
    if (!response || !filename) return -1;
    FILE *file = fopen(filename, "wb");
    if (!file) {
        fprintf(stderr, "Error: Failed to open file for writing: %s\n", filename);
        return -1;
    }
    if (response->body && response->body_size > 0) {
        size_t written = fwrite(response->body, 1, response->body_size, file);
        if (written != response->body_size) {
            fclose(file);
            fprintf(stderr, "Error: Failed to write all data to file\n");
            return -1;
        }
    }
    fclose(file);
    printf("Saved %zu bytes to %s\n", response->body_size, filename);
    return 0;
}

static void print_response(httpie_response_t *response, const char *output_file, int verbose) {
    if (!response) {
        printf("Error: No response received\n");
        return;
    }
    if (response->error) {
        fprintf(stderr, "Error: %s\n", response->error);
        return;
    }
    if (output_file) {
        save_response_to_file(response, output_file);
        return;
    }
    printf("HTTP/1.1 %d\n", response->status_code);
    if (verbose) {
        printf("\n[Response Headers]\n");
    }
    if (response->body && response->body_size > 0) {
        printf("\n");
        int is_binary = 0;
        int null_count = 0;
        size_t check_len = response->body_size < 512 ? response->body_size : 512;
        for (size_t i = 0; i < check_len; i++) {
            unsigned char c = (unsigned char)response->body[i];
            if (c == '\0') {
                null_count++;
                if (null_count > 5) {
                    is_binary = 1;
                    break;
                }
            }
        }
        if (!is_binary) {
            fwrite(response->body, 1, response->body_size, stdout);
            if (response->body_size > 0 && response->body[response->body_size - 1] != '\n') {
                printf("\n");
            }
        }
    } else {
        printf("\n");
    }
}

static void parse_auth(const char *auth_str, char **auth_type, char **credentials) {
    if (!auth_str) return;
    const char *colon = strchr(auth_str, ':');
    if (!colon) return;
    size_t type_len = (size_t)(colon - auth_str);
    *auth_type = malloc(type_len + 1);
    strncpy(*auth_type, auth_str, type_len);
    (*auth_type)[type_len] = '\0';
    const char *cred = colon + 1;
    *credentials = malloc(strlen(cred) + 1);
    strcpy(*credentials, cred);
}

static void set_auth_header(httpie_client_t *client, const char *auth_str) {
    if (!auth_str) return;
    char *auth_type = NULL;
    char *credentials = NULL;
    parse_auth(auth_str, &auth_type, &credentials);
    if (!auth_type || !credentials) {
        if (auth_type) free(auth_type);
        if (credentials) free(credentials);
        return;
    }
    if (strcasecmp_impl(auth_type, "basic") == 0) {
        char *header_value = malloc(strlen("Basic ") + strlen(credentials) + 1);
        sprintf(header_value, "Basic %s", credentials);
        httpie_set_header(client, "Authorization", header_value);
        free(header_value);
    } else if (strcasecmp_impl(auth_type, "bearer") == 0) {
        char *header_value = malloc(strlen("Bearer ") + strlen(credentials) + 1);
        sprintf(header_value, "Bearer %s", credentials);
        httpie_set_header(client, "Authorization", header_value);
        free(header_value);
    }
    free(auth_type);
    free(credentials);
}

static void print_usage(const char *prog_name) {
    printf("Usage: %s [OPTIONS] [METHOD] URL [REQUEST_ITEMS...]\n", prog_name);
    printf("\nMake HTTP requests using libhttpie\n\n");
    printf("Options:\n");
    printf("  -o, --output FILE       Save response body to file\n");
    printf("  -O                      Save response with filename from URL\n");
    printf("  -b, --cookie COOKIE     Send cookie string\n");
    printf("  -c, --cookie-file FILE  Read cookies from file\n");
    printf("  -j, --cookie-jar FILE   Save cookies to file\n");
    printf("  --chrome                Use Chrome user agent\n");
    printf("  -v, --verbose           Verbose output\n");
    printf("  -f, --follow            Follow redirects\n");
    printf("  --timeout SECONDS       Request timeout (default: 30)\n");
    printf("  -x, --proxy PROXY       Use proxy\n");
    printf("  -a, --auth TYPE:CRED    Authentication (basic:user:pass or bearer:token)\n");
    printf("  --json                  Send JSON data\n");
    printf("  --form                  Send form data\n");
    printf("  --check-status          Exit with error code on HTTP error (4xx, 5xx)\n");
    printf("  -h, --help              Show this help\n\n");
    printf("Examples:\n");
    printf("  %s GET https://httpbingo.org/get\n", prog_name);
    printf("  %s POST https://httpbingo.org/post --json 'name:=John' 'age:=30'\n", prog_name);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        print_usage(argv[0]);
        return 1;
    }
    if (strcmp(argv[1], "-h") == 0 || strcmp(argv[1], "--help") == 0) {
        print_usage(argv[0]);
        return 0;
    }

    curl_global_init(CURL_GLOBAL_DEFAULT);

    httpie_client_t *client = httpie_new();
    if (!client) {
        fprintf(stderr, "Error: Failed to create HTTP client\n");
        curl_global_cleanup();
        return 1;
    }

    httpie_options_t opts = {0};
    opts.timeout = 30;
    opts.follow_redirects = 0;

    const char *method = "GET";
    const char *url = NULL;
    const char *headers[MAX_HEADERS];
    int header_count = 0;
    char *query_params[MAX_QUERY_PARAMS];
    int query_count = 0;
    char *form_items[MAX_FORM_ITEMS];
    int form_count = 0;
    char *json_items[MAX_JSON_ITEMS];
    int json_count = 0;
    char *body = NULL;
    size_t body_size = 0;
    int body_from_file = 0;
    char *allocated_output_file = NULL;
    char *final_url = NULL;

    int arg_idx = 1;

    while (arg_idx < argc && argv[arg_idx][0] == '-') {
        if (strcmp(argv[arg_idx], "-o") == 0 || strcmp(argv[arg_idx], "--output") == 0) {
            if (arg_idx + 1 < argc) {
                opts.output_file = argv[arg_idx + 1];
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: %s requires a filename\n", argv[arg_idx]);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "-O") == 0) {
            opts.use_url_filename = 1;
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "-b") == 0 || strcmp(argv[arg_idx], "--cookie") == 0) {
            if (arg_idx + 1 < argc) {
                opts.cookie_string = argv[arg_idx + 1];
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: %s requires a cookie string\n", argv[arg_idx]);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "-c") == 0 || strcmp(argv[arg_idx], "--cookie-file") == 0) {
            if (arg_idx + 1 < argc) {
                opts.cookie_file = argv[arg_idx + 1];
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: %s requires a filename\n", argv[arg_idx]);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "-j") == 0 || strcmp(argv[arg_idx], "--cookie-jar") == 0) {
            if (arg_idx + 1 < argc) {
                opts.cookie_jar = argv[arg_idx + 1];
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: %s requires a filename\n", argv[arg_idx]);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "--chrome") == 0) {
            opts.use_chrome_ua = 1;
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "-v") == 0 || strcmp(argv[arg_idx], "--verbose") == 0) {
            opts.verbose = 1;
            httpie_set_verbose(client, 1);
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "-f") == 0 || strcmp(argv[arg_idx], "--follow") == 0) {
            opts.follow_redirects = 1;
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "--timeout") == 0) {
            if (arg_idx + 1 < argc) {
                opts.timeout = atol(argv[arg_idx + 1]);
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: --timeout requires a number\n");
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "-x") == 0 || strcmp(argv[arg_idx], "--proxy") == 0) {
            if (arg_idx + 1 < argc) {
                opts.proxy = argv[arg_idx + 1];
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: %s requires a proxy URL\n", argv[arg_idx]);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "-a") == 0 || strcmp(argv[arg_idx], "--auth") == 0) {
            if (arg_idx + 1 < argc) {
                opts.auth = argv[arg_idx + 1];
                arg_idx += 2;
            } else {
                fprintf(stderr, "Error: %s requires authentication string\n", argv[arg_idx]);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
        } else if (strcmp(argv[arg_idx], "--json") == 0) {
            opts.json_mode = 1;
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "--form") == 0) {
            opts.form_mode = 1;
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "--check-status") == 0) {
            opts.check_status = 1;
            arg_idx++;
        } else if (strcmp(argv[arg_idx], "-h") == 0 || strcmp(argv[arg_idx], "--help") == 0) {
            print_usage(argv[0]);
            httpie_free(client);
            curl_global_cleanup();
            return 0;
        } else {
            break;
        }
    }

    if (opts.use_chrome_ua) {
        httpie_set_user_agent(client, CHROME_USER_AGENT);
    } else {
        httpie_set_user_agent(client, "httpie/" HTTPIE_VERSION_STRING " (libhttpie)");
    }
    httpie_set_timeout(client, opts.timeout);

    if (opts.cookie_file) httpie_set_cookie_file(client, opts.cookie_file);
    if (opts.cookie_jar) httpie_set_cookie_jar(client, opts.cookie_jar);
    if (opts.cookie_string) httpie_set_cookie(client, opts.cookie_string);
    if (opts.auth) set_auth_header(client, opts.auth);

    if (argc > arg_idx && is_method(argv[arg_idx])) {
        method = argv[arg_idx];
        arg_idx++;
    }

    if (argc > arg_idx) {
        if (is_url(argv[arg_idx])) {
            url = argv[arg_idx];
            arg_idx++;
        } else {
            fprintf(stderr, "Error: Invalid URL: %s\n", argv[arg_idx]);
            httpie_free(client);
            curl_global_cleanup();
            return 1;
        }
    } else {
        fprintf(stderr, "Error: URL is required\n");
        print_usage(argv[0]);
        httpie_free(client);
        curl_global_cleanup();
        return 1;
    }

    for (int i = arg_idx; i < argc; i++) {
        if (is_header(argv[i])) {
            if (header_count < MAX_HEADERS) headers[header_count++] = argv[i];
        } else if (is_query_param(argv[i])) {
            if (query_count < MAX_QUERY_PARAMS) query_params[query_count++] = argv[i];
        } else if (is_json_data(argv[i]) || opts.json_mode) {
            if (json_count < MAX_JSON_ITEMS) json_items[json_count++] = argv[i];
        } else if (is_form_data(argv[i]) || opts.form_mode) {
            if (form_count < MAX_FORM_ITEMS) form_items[form_count++] = argv[i];
        } else if (is_file_upload(argv[i])) {
            if (form_count < MAX_FORM_ITEMS) form_items[form_count++] = argv[i];
        } else if (argv[i][0] == '@' && strlen(argv[i]) > 1) {
            const char *filename = argv[i] + 1;
            body = read_file(filename, &body_size);
            if (!body) {
                fprintf(stderr, "Error: Failed to read file: %s\n", filename);
                httpie_free(client);
                curl_global_cleanup();
                return 1;
            }
            body_from_file = 1;
        } else {
            if (!body) {
                size_t len = strlen(argv[i]);
                body = malloc(len + 1);
                if (body) {
                    strcpy(body, argv[i]);
                    body_size = len;
                }
            }
        }
    }

    if (query_count > 0) {
        char *query = build_query_string(query_params, query_count);
        if (query) {
            final_url = append_query_to_url(url, query);
            free(query);
        } else {
            final_url = malloc(strlen(url) + 1);
            if (final_url) strcpy(final_url, url);
        }
    } else {
        final_url = malloc(strlen(url) + 1);
        if (final_url) strcpy(final_url, url);
    }

    if (json_count > 0) {
        char *json_body = build_json_data(json_items, json_count);
        if (json_body) {
            if (body && body_from_file) free(body);
            else if (body) free(body);
            body = json_body;
            body_size = strlen(json_body);
            httpie_set_header(client, "Content-Type", "application/json");
        }
    } else if (form_count > 0) {
        char *form_body = build_form_data(form_items, form_count);
        if (form_body) {
            if (body && body_from_file) free(body);
            else if (body) free(body);
            body = form_body;
            body_size = strlen(form_body);
            httpie_set_header(client, "Content-Type", "application/x-www-form-urlencoded");
        }
    }

    for (int i = 0; i < header_count; i++) {
        const char *header_str = headers[i];
        char *colon = strchr(header_str, ':');
        if (colon) {
            size_t name_len = (size_t)(colon - header_str);
            char *name = malloc(name_len + 1);
            const char *value = colon + 1;
            while (*value == ' ' || *value == '\t') value++;
            if (name) {
                strncpy(name, header_str, name_len);
                name[name_len] = '\0';
                httpie_set_header(client, name, value);
                free(name);
            }
        }
    }

    httpie_response_t *response = NULL;

    if (strcasecmp_impl(method, "GET") == 0) {
        response = httpie_get(client, final_url);
    } else if (strcasecmp_impl(method, "POST") == 0) {
        response = httpie_post(client, final_url, body);
    } else if (strcasecmp_impl(method, "PUT") == 0) {
        response = httpie_put(client, final_url, body);
    } else if (strcasecmp_impl(method, "DELETE") == 0) {
        response = httpie_delete(client, final_url);
    } else if (strcasecmp_impl(method, "PATCH") == 0) {
        response = httpie_patch(client, final_url, body);
    } else {
        response = httpie_request(client, method, final_url, body,
                                  header_count > 0 ? headers : NULL, (size_t)header_count);
    }

    if (opts.use_url_filename && final_url) {
        allocated_output_file = extract_filename(final_url);
        if (allocated_output_file) opts.output_file = allocated_output_file;
        else opts.output_file = "index.html";
    }

    print_response(response, opts.output_file, opts.verbose);

    int exit_code = 0;
    if (response) {
        if (opts.check_status && response->status_code >= 400) exit_code = 1;
        httpie_response_free(response);
    }

    if (body && body_from_file) free(body);
    else if (body) free(body);
    if (final_url && final_url != url) free(final_url);
    if (allocated_output_file) free(allocated_output_file);

    httpie_free(client);
    curl_global_cleanup();
    return exit_code;
}
