#ifndef HTTPIE_H
#define HTTPIE_H

#include <stddef.h>
#include <stdbool.h>
#include "resty.h"

#ifdef __cplusplus
extern "C" {
#endif

#define HTTPIE_VERSION_MAJOR 1
#define HTTPIE_VERSION_MINOR 0
#define HTTPIE_VERSION_PATCH 0
#define HTTPIE_VERSION_STRING "1.0.0"

typedef struct httpie_client httpie_client_t;
typedef struct httpie_response httpie_response_t;
typedef struct httpie_request httpie_request_t;

struct httpie_response {
    int status_code;
    char *body;
    size_t body_size;
    char *error;
};

struct httpie_request {
    char *url;
    char *method;
    char *body;
    size_t body_size;
    char **headers;
    size_t header_count;
};

struct httpie_client {
    resty_client_t *resty;
    long timeout;
    bool verbose;
    char *user_agent;
    char **default_headers;
    size_t default_header_count;
    char *cookie_file;
    char *cookie_jar;
    char *cookie_string;
};

httpie_client_t *httpie_new(void);
void httpie_free(httpie_client_t *client);

int httpie_set_timeout(httpie_client_t *client, long timeout_seconds);
int httpie_set_verbose(httpie_client_t *client, bool verbose);
int httpie_set_user_agent(httpie_client_t *client, const char *user_agent);
int httpie_set_header(httpie_client_t *client, const char *name, const char *value);
int httpie_clear_headers(httpie_client_t *client);
int httpie_set_cookie_file(httpie_client_t *client, const char *cookie_file);
int httpie_set_cookie_jar(httpie_client_t *client, const char *cookie_jar);
int httpie_set_cookie(httpie_client_t *client, const char *cookie);

httpie_response_t *httpie_get(httpie_client_t *client, const char *url);
httpie_response_t *httpie_post(httpie_client_t *client, const char *url, const char *body);
httpie_response_t *httpie_put(httpie_client_t *client, const char *url, const char *body);
httpie_response_t *httpie_delete(httpie_client_t *client, const char *url);
httpie_response_t *httpie_patch(httpie_client_t *client, const char *url, const char *body);

httpie_response_t *httpie_request(httpie_client_t *client, const char *method,
                                   const char *url, const char *body,
                                   const char **headers, size_t header_count);

void httpie_response_free(httpie_response_t *response);
const char *httpie_response_body(httpie_response_t *response);
int httpie_response_status(httpie_response_t *response);
const char *httpie_response_error(httpie_response_t *response);

#ifdef __cplusplus
}
#endif

#endif
