#include "resty.h"
#include "curl.h"
#include <stdlib.h>
#include <string.h>
#include <stdio.h>

typedef struct {
    char *data;
    size_t size;
} write_data_t;

static size_t write_callback(void *contents, size_t size, size_t nmemb, void *userp) {
    size_t realsize = size * nmemb;
    write_data_t *mem = (write_data_t *)userp;
    char *ptr = realloc(mem->data, mem->size + realsize + 1);
    if (!ptr) return 0;
    mem->data = ptr;
    memcpy(&(mem->data[mem->size]), contents, realsize);
    mem->size += realsize;
    mem->data[mem->size] = 0;
    return realsize;
}

static resty_response_t *perform_request(CURL *curl, resty_client_t *client,
                                          const char *url, const char *method,
                                          const char *body,
                                          const char **extra_headers,
                                          size_t extra_header_count) {
    struct curl_slist *header_list = NULL;
    CURLcode res;

    curl_easy_setopt(curl, CURLOPT_URL, url);

    if (strcmp(method, "GET") == 0) {
        curl_easy_setopt(curl, CURLOPT_HTTPGET, 1L);
    } else if (strcmp(method, "POST") == 0) {
        curl_easy_setopt(curl, CURLOPT_POST, 1L);
        if (body) {
            curl_easy_setopt(curl, CURLOPT_POSTFIELDS, body);
            curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, (long)strlen(body));
        }
    } else if (strcmp(method, "PUT") == 0) {
        curl_easy_setopt(curl, CURLOPT_CUSTOMREQUEST, "PUT");
        if (body) {
            curl_easy_setopt(curl, CURLOPT_POSTFIELDS, body);
            curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, (long)strlen(body));
        }
    } else if (strcmp(method, "DELETE") == 0) {
        curl_easy_setopt(curl, CURLOPT_CUSTOMREQUEST, "DELETE");
        if (body) {
            curl_easy_setopt(curl, CURLOPT_POSTFIELDS, body);
            curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, (long)strlen(body));
        }
    } else if (strcmp(method, "PATCH") == 0) {
        curl_easy_setopt(curl, CURLOPT_CUSTOMREQUEST, "PATCH");
        if (body) {
            curl_easy_setopt(curl, CURLOPT_POSTFIELDS, body);
            curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, (long)strlen(body));
        }
    } else if (strcmp(method, "HEAD") == 0) {
        curl_easy_setopt(curl, CURLOPT_NOBODY, 1L);
    } else {
        curl_easy_setopt(curl, CURLOPT_CUSTOMREQUEST, method);
        if (body) {
            curl_easy_setopt(curl, CURLOPT_POSTFIELDS, body);
            curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, (long)strlen(body));
        }
    }

    for (size_t i = 0; i < client->header_count; i++) {
        header_list = curl_slist_append(header_list, client->headers[i]);
    }

    for (size_t i = 0; i < extra_header_count; i++) {
        header_list = curl_slist_append(header_list, extra_headers[i]);
    }

    if (header_list) {
        curl_easy_setopt(curl, CURLOPT_HTTPHEADER, header_list);
    }

    if (client->timeout > 0) {
        curl_easy_setopt(curl, CURLOPT_TIMEOUT, client->timeout);
    }

    curl_easy_setopt(curl, CURLOPT_VERBOSE, client->verbose ? 1L : 0L);

    if (client->user_agent) {
        curl_easy_setopt(curl, CURLOPT_USERAGENT, client->user_agent);
    }

    if (client->cookie_file) {
        curl_easy_setopt(curl, CURLOPT_COOKIEFILE, client->cookie_file);
    }

    if (client->cookie_jar) {
        curl_easy_setopt(curl, CURLOPT_COOKIEJAR, client->cookie_jar);
    }

    if (client->cookie_string) {
        curl_easy_setopt(curl, CURLOPT_COOKIE, client->cookie_string);
    }

    curl_easy_setopt(curl, CURLOPT_FOLLOWLOCATION, client->follow_redirects ? 1L : 0L);

    const char *ca_bundle_paths[] = {
        "curl-ca-bundle.crt", "curl-ca-bundle", "ca-bundle.crt", "ca-bundle",
        "cacert.pem", "cacert.crt", "ca-certificates.crt", "ca-certificates",
        "/etc/ssl/certs/ca-bundle.crt", "/etc/ssl/certs/ca-certificates.crt",
        "/usr/ssl/certs/ca-bundle.crt", "/mingw64/ssl/certs/ca-bundle.crt",
        "/usr/local/ssl/certs/ca-bundle.crt", "/mingw64/etc/ssl/certs/ca-bundle.crt",
        NULL
    };

    int ca_bundle_found = 0;
    for (int i = 0; ca_bundle_paths[i] != NULL; i++) {
        FILE *test_file = fopen(ca_bundle_paths[i], "r");
        if (test_file) {
            fseek(test_file, 0, SEEK_END);
            long file_size = ftell(test_file);
            fclose(test_file);
            if (file_size > 100) {
                curl_easy_setopt(curl, CURLOPT_CAINFO, ca_bundle_paths[i]);
                ca_bundle_found = 1;
                break;
            }
        }
    }

    if (ca_bundle_found) {
        curl_easy_setopt(curl, CURLOPT_SSL_VERIFYPEER, 1L);
        curl_easy_setopt(curl, CURLOPT_SSL_VERIFYHOST, 2L);
    } else {
        curl_easy_setopt(curl, CURLOPT_SSL_VERIFYPEER, 0L);
        curl_easy_setopt(curl, CURLOPT_SSL_VERIFYHOST, 0L);
    }

    write_data_t chunk;
    chunk.data = malloc(1);
    chunk.size = 0;

    curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, write_callback);
    curl_easy_setopt(curl, CURLOPT_WRITEDATA, (void *)&chunk);

    res = curl_easy_perform(curl);

    if (res == CURLE_SSL_CACERT_BADFILE && ca_bundle_found) {
        curl_easy_setopt(curl, CURLOPT_CAINFO, NULL);
        curl_easy_setopt(curl, CURLOPT_SSL_VERIFYPEER, 0L);
        curl_easy_setopt(curl, CURLOPT_SSL_VERIFYHOST, 0L);
        free(chunk.data);
        chunk.data = malloc(1);
        chunk.size = 0;
        res = curl_easy_perform(curl);
    }

    resty_response_t *response = malloc(sizeof(resty_response_t));
    if (!response) {
        free(chunk.data);
        curl_slist_free_all(header_list);
        return NULL;
    }

    response->body = NULL;
    response->body_size = 0;
    response->status_code = 0;
    response->error = NULL;

    if (res != CURLE_OK) {
        response->error = malloc(strlen(curl_easy_strerror(res)) + 1);
        if (response->error) {
            strcpy(response->error, curl_easy_strerror(res));
        }
        free(chunk.data);
        curl_slist_free_all(header_list);
        return response;
    }

    long http_code = 0;
    curl_easy_getinfo(curl, CURLINFO_RESPONSE_CODE, &http_code);
    response->status_code = (int)http_code;

    if (chunk.size > 0) {
        response->body = chunk.data;
        response->body_size = chunk.size;
    } else {
        free(chunk.data);
    }

    curl_slist_free_all(header_list);
    return response;
}

resty_client_t *resty_new(void) {
    resty_client_t *client = malloc(sizeof(resty_client_t));
    if (!client) return NULL;

    client->curl_handle = curl_easy_init();
    if (!client->curl_handle) {
        free(client);
        return NULL;
    }

    client->timeout = 30;
    client->verbose = 0;
    client->follow_redirects = 1;
    client->user_agent = NULL;
    client->headers = NULL;
    client->header_count = 0;
    client->cookie_file = NULL;
    client->cookie_jar = NULL;
    client->cookie_string = NULL;

    return client;
}

void resty_free(resty_client_t *client) {
    if (!client) return;

    if (client->curl_handle) {
        curl_easy_cleanup((CURL *)client->curl_handle);
    }

    if (client->user_agent) free(client->user_agent);
    if (client->headers) {
        for (size_t i = 0; i < client->header_count; i++) {
            free(client->headers[i]);
        }
        free(client->headers);
    }
    if (client->cookie_file) free(client->cookie_file);
    if (client->cookie_jar) free(client->cookie_jar);
    if (client->cookie_string) free(client->cookie_string);

    free(client);
}

void resty_set_timeout(resty_client_t *client, long timeout_seconds) {
    if (client) client->timeout = timeout_seconds;
}

void resty_set_verbose(resty_client_t *client, int verbose) {
    if (client) client->verbose = verbose;
}

void resty_set_user_agent(resty_client_t *client, const char *user_agent) {
    if (!client || !user_agent) return;
    if (client->user_agent) free(client->user_agent);
    client->user_agent = malloc(strlen(user_agent) + 1);
    if (client->user_agent) strcpy(client->user_agent, user_agent);
}

void resty_set_header(resty_client_t *client, const char *name, const char *value) {
    if (!client || !name || !value) return;

    size_t header_len = strlen(name) + strlen(value) + 3;
    char *header = malloc(header_len);
    if (!header) return;
    snprintf(header, header_len, "%s: %s", name, value);

    char **new_headers = realloc(client->headers,
                                  (client->header_count + 1) * sizeof(char *));
    if (!new_headers) {
        free(header);
        return;
    }

    client->headers = new_headers;
    client->headers[client->header_count] = header;
    client->header_count++;
}

void resty_clear_headers(resty_client_t *client) {
    if (!client) return;
    if (client->headers) {
        for (size_t i = 0; i < client->header_count; i++) {
            free(client->headers[i]);
        }
        free(client->headers);
        client->headers = NULL;
        client->header_count = 0;
    }
}

void resty_set_cookie(resty_client_t *client, const char *cookie) {
    if (!client || !cookie) return;
    if (client->cookie_string) free(client->cookie_string);
    client->cookie_string = malloc(strlen(cookie) + 1);
    if (client->cookie_string) strcpy(client->cookie_string, cookie);
}

void resty_set_cookie_file(resty_client_t *client, const char *cookie_file) {
    if (!client || !cookie_file) return;
    if (client->cookie_file) free(client->cookie_file);
    client->cookie_file = malloc(strlen(cookie_file) + 1);
    if (client->cookie_file) strcpy(client->cookie_file, cookie_file);
}

void resty_set_cookie_jar(resty_client_t *client, const char *cookie_jar) {
    if (!client || !cookie_jar) return;
    if (client->cookie_jar) free(client->cookie_jar);
    client->cookie_jar = malloc(strlen(cookie_jar) + 1);
    if (client->cookie_jar) strcpy(client->cookie_jar, cookie_jar);
}

void resty_set_follow_redirects(resty_client_t *client, int follow) {
    if (client) client->follow_redirects = follow;
}

resty_response_t *resty_get(resty_client_t *client, const char *url) {
    return resty_request(client, "GET", url, NULL, NULL, 0);
}

resty_response_t *resty_post(resty_client_t *client, const char *url, const char *body) {
    return resty_request(client, "POST", url, body, NULL, 0);
}

resty_response_t *resty_put(resty_client_t *client, const char *url, const char *body) {
    return resty_request(client, "PUT", url, body, NULL, 0);
}

resty_response_t *resty_delete(resty_client_t *client, const char *url) {
    return resty_request(client, "DELETE", url, NULL, NULL, 0);
}

resty_response_t *resty_patch(resty_client_t *client, const char *url, const char *body) {
    return resty_request(client, "PATCH", url, body, NULL, 0);
}

resty_response_t *resty_head(resty_client_t *client, const char *url) {
    return resty_request(client, "HEAD", url, NULL, NULL, 0);
}

resty_response_t *resty_request(resty_client_t *client, const char *method,
                                 const char *url, const char *body,
                                 const char **extra_headers, size_t extra_header_count) {
    if (!client || !method || !url) return NULL;

    CURL *curl = (CURL *)client->curl_handle;
    if (!curl) return NULL;

    curl_easy_reset(curl);

    return perform_request(curl, client, url, method, body, extra_headers, extra_header_count);
}

void resty_response_free(resty_response_t *response) {
    if (!response) return;
    if (response->body) free(response->body);
    if (response->error) free(response->error);
    free(response);
}

const char *resty_response_body(resty_response_t *response) {
    return response ? response->body : NULL;
}

int resty_response_status(resty_response_t *response) {
    return response ? response->status_code : -1;
}

const char *resty_response_error(resty_response_t *response) {
    return response ? response->error : NULL;
}
