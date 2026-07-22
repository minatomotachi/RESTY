#ifndef RESTY_H
#define RESTY_H

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

#define RESTY_VERSION_MAJOR 1
#define RESTY_VERSION_MINOR 0
#define RESTY_VERSION_PATCH 0
#define RESTY_VERSION_STRING "1.0.0"

typedef struct resty_client resty_client_t;
typedef struct resty_response resty_response_t;

struct resty_response {
    int status_code;
    char *body;
    size_t body_size;
    char *error;
};

struct resty_client {
    void *curl_handle;
    long timeout;
    int verbose;
    char *user_agent;
    char **headers;
    size_t header_count;
    char *cookie_file;
    char *cookie_jar;
    char *cookie_string;
    int follow_redirects;
};

resty_client_t *resty_new(void);
void resty_free(resty_client_t *client);

void resty_set_timeout(resty_client_t *client, long timeout_seconds);
void resty_set_verbose(resty_client_t *client, int verbose);
void resty_set_user_agent(resty_client_t *client, const char *user_agent);
void resty_set_header(resty_client_t *client, const char *name, const char *value);
void resty_clear_headers(resty_client_t *client);
void resty_set_cookie(resty_client_t *client, const char *cookie);
void resty_set_cookie_file(resty_client_t *client, const char *cookie_file);
void resty_set_cookie_jar(resty_client_t *client, const char *cookie_jar);
void resty_set_follow_redirects(resty_client_t *client, int follow);

resty_response_t *resty_get(resty_client_t *client, const char *url);
resty_response_t *resty_post(resty_client_t *client, const char *url, const char *body);
resty_response_t *resty_put(resty_client_t *client, const char *url, const char *body);
resty_response_t *resty_delete(resty_client_t *client, const char *url);
resty_response_t *resty_patch(resty_client_t *client, const char *url, const char *body);
resty_response_t *resty_head(resty_client_t *client, const char *url);
resty_response_t *resty_request(resty_client_t *client, const char *method,
                                 const char *url, const char *body,
                                 const char **extra_headers, size_t extra_header_count);

void resty_response_free(resty_response_t *response);
const char *resty_response_body(resty_response_t *response);
int resty_response_status(resty_response_t *response);
const char *resty_response_error(resty_response_t *response);

#ifdef __cplusplus
}
#endif

#endif
