#include "httpie.h"
#include "resty.h"
#include <stdlib.h>
#include <string.h>
#include <stdio.h>

httpie_client_t *httpie_new(void) {
    httpie_client_t *client = malloc(sizeof(httpie_client_t));
    if (!client) return NULL;

    client->resty = resty_new();
    if (!client->resty) {
        free(client);
        return NULL;
    }

    client->timeout = 30;
    client->verbose = false;
    client->user_agent = NULL;
    client->default_headers = NULL;
    client->default_header_count = 0;
    client->cookie_file = NULL;
    client->cookie_jar = NULL;
    client->cookie_string = NULL;

    return client;
}

void httpie_free(httpie_client_t *client) {
    if (!client) return;

    if (client->resty) {
        resty_free(client->resty);
    }

    if (client->user_agent) free(client->user_agent);
    if (client->default_headers) {
        for (size_t i = 0; i < client->default_header_count; i++) {
            free(client->default_headers[i]);
        }
        free(client->default_headers);
    }
    if (client->cookie_file) free(client->cookie_file);
    if (client->cookie_jar) free(client->cookie_jar);
    if (client->cookie_string) free(client->cookie_string);

    free(client);
}

int httpie_set_timeout(httpie_client_t *client, long timeout_seconds) {
    if (!client) return -1;
    client->timeout = timeout_seconds;
    resty_set_timeout(client->resty, timeout_seconds);
    return 0;
}

int httpie_set_verbose(httpie_client_t *client, bool verbose) {
    if (!client) return -1;
    client->verbose = verbose;
    resty_set_verbose(client->resty, verbose ? 1 : 0);
    return 0;
}

int httpie_set_user_agent(httpie_client_t *client, const char *user_agent) {
    if (!client || !user_agent) return -1;

    if (client->user_agent) free(client->user_agent);
    client->user_agent = malloc(strlen(user_agent) + 1);
    if (!client->user_agent) return -1;
    strcpy(client->user_agent, user_agent);

    resty_set_user_agent(client->resty, user_agent);
    return 0;
}

int httpie_set_header(httpie_client_t *client, const char *name, const char *value) {
    if (!client || !name || !value) return -1;

    size_t header_len = strlen(name) + strlen(value) + 3;
    char *header = malloc(header_len);
    if (!header) return -1;
    snprintf(header, header_len, "%s: %s", name, value);

    char **new_headers = realloc(client->default_headers,
                                  (client->default_header_count + 1) * sizeof(char *));
    if (!new_headers) {
        free(header);
        return -1;
    }

    client->default_headers = new_headers;
    client->default_headers[client->default_header_count] = header;
    client->default_header_count++;

    resty_set_header(client->resty, name, value);
    return 0;
}

int httpie_clear_headers(httpie_client_t *client) {
    if (!client) return -1;

    if (client->default_headers) {
        for (size_t i = 0; i < client->default_header_count; i++) {
            free(client->default_headers[i]);
        }
        free(client->default_headers);
        client->default_headers = NULL;
        client->default_header_count = 0;
    }

    resty_clear_headers(client->resty);
    return 0;
}

int httpie_set_cookie_file(httpie_client_t *client, const char *cookie_file) {
    if (!client || !cookie_file) return -1;

    if (client->cookie_file) free(client->cookie_file);
    client->cookie_file = malloc(strlen(cookie_file) + 1);
    if (!client->cookie_file) return -1;
    strcpy(client->cookie_file, cookie_file);

    resty_set_cookie_file(client->resty, cookie_file);
    return 0;
}

int httpie_set_cookie_jar(httpie_client_t *client, const char *cookie_jar) {
    if (!client || !cookie_jar) return -1;

    if (client->cookie_jar) free(client->cookie_jar);
    client->cookie_jar = malloc(strlen(cookie_jar) + 1);
    if (!client->cookie_jar) return -1;
    strcpy(client->cookie_jar, cookie_jar);

    resty_set_cookie_jar(client->resty, cookie_jar);
    return 0;
}

int httpie_set_cookie(httpie_client_t *client, const char *cookie) {
    if (!client || !cookie) return -1;

    if (client->cookie_string) free(client->cookie_string);
    client->cookie_string = malloc(strlen(cookie) + 1);
    if (!client->cookie_string) return -1;
    strcpy(client->cookie_string, cookie);

    resty_set_cookie(client->resty, cookie);
    return 0;
}

httpie_response_t *httpie_get(httpie_client_t *client, const char *url) {
    if (!client || !url) return NULL;
    return httpie_request(client, "GET", url, NULL, NULL, 0);
}

httpie_response_t *httpie_post(httpie_client_t *client, const char *url, const char *body) {
    if (!client || !url) return NULL;
    return httpie_request(client, "POST", url, body, NULL, 0);
}

httpie_response_t *httpie_put(httpie_client_t *client, const char *url, const char *body) {
    if (!client || !url) return NULL;
    return httpie_request(client, "PUT", url, body, NULL, 0);
}

httpie_response_t *httpie_delete(httpie_client_t *client, const char *url) {
    if (!client || !url) return NULL;
    return httpie_request(client, "DELETE", url, NULL, NULL, 0);
}

httpie_response_t *httpie_patch(httpie_client_t *client, const char *url, const char *body) {
    if (!client || !url) return NULL;
    return httpie_request(client, "PATCH", url, body, NULL, 0);
}

httpie_response_t *httpie_request(httpie_client_t *client, const char *method,
                                   const char *url, const char *body,
                                   const char **headers, size_t header_count) {
    if (!client || !method || !url || !client->resty) return NULL;

    resty_response_t *rresp = resty_request(client->resty, method, url, body,
                                             headers, header_count);
    if (!rresp) return NULL;

    httpie_response_t *response = malloc(sizeof(httpie_response_t));
    if (!response) {
        resty_response_free(rresp);
        return NULL;
    }

    response->status_code = rresp->status_code;
    response->body = rresp->body;
    response->body_size = rresp->body_size;
    response->error = rresp->error;

    free(rresp);

    return response;
}

void httpie_response_free(httpie_response_t *response) {
    if (!response) return;
    if (response->body) free(response->body);
    if (response->error) free(response->error);
    free(response);
}

const char *httpie_response_body(httpie_response_t *response) {
    return response ? response->body : NULL;
}

int httpie_response_status(httpie_response_t *response) {
    return response ? response->status_code : -1;
}

const char *httpie_response_error(httpie_response_t *response) {
    return response ? response->error : NULL;
}
