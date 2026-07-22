#include "resty.h"
#include "httpie.h"
#include "curl.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void print_separator(const char *label) {
    printf("\n=== %s ===\n", label);
}

static void demo_resty_direct(void) {
    print_separator("libresty (direct curl wrapper)");

    resty_client_t *client = resty_new();
    if (!client) {
        fprintf(stderr, "Failed to create resty client\n");
        return;
    }

    resty_set_user_agent(client, "tidy/" RESTY_VERSION_STRING);
    resty_set_timeout(client, 10);

    resty_response_t *resp = resty_get(client, "https://httpbingo.org/get");
    if (resp) {
        if (resp->error) {
            printf("Error: %s\n", resp->error);
        } else {
            printf("GET /get -> %d (%zu bytes)\n", resp->status_code, resp->body_size);
        }
        resty_response_free(resp);
    }

    resp = resty_post(client, "https://httpbingo.org/post", "{\"via\":\"resty\"}");
    if (resp) {
        if (resp->error) {
            printf("Error: %s\n", resp->error);
        } else {
            printf("POST /post -> %d (%zu bytes)\n", resp->status_code, resp->body_size);
        }
        resty_response_free(resp);
    }

    resty_free(client);
}

static void demo_httpie_layer(void) {
    print_separator("libhttpie (resty-based)");

    httpie_client_t *client = httpie_new();
    if (!client) {
        fprintf(stderr, "Failed to create httpie client\n");
        return;
    }

    httpie_set_user_agent(client, "tidy/" HTTPIE_VERSION_STRING " (libhttpie)");
    httpie_set_timeout(client, 10);
    httpie_set_header(client, "Accept", "application/json");

    httpie_response_t *resp = httpie_get(client, "https://httpbingo.org/get");
    if (resp) {
        if (resp->error) {
            printf("Error: %s\n", resp->error);
        } else {
            printf("GET /get -> %d (%zu bytes)\n", resp->status_code, resp->body_size);
        }
        httpie_response_free(resp);
    }

    resp = httpie_post(client, "https://httpbingo.org/post",
                       "{\"hello\":\"from tidy via httpie\"}");
    if (resp) {
        if (resp->error) {
            printf("Error: %s\n", resp->error);
        } else {
            printf("POST /post -> %d (%zu bytes)\n", resp->status_code, resp->body_size);
        }
        httpie_response_free(resp);
    }

    resp = httpie_delete(client, "https://httpbingo.org/delete");
    if (resp) {
        if (resp->error) {
            printf("Error: %s\n", resp->error);
        } else {
            printf("DELETE /delete -> %d (%zu bytes)\n", resp->status_code, resp->body_size);
        }
        httpie_response_free(resp);
    }

    httpie_free(client);
}

int main(void) {
    printf("tidy — layered HTTP library demo\n");
    printf("  libresty  -> libcurl\n");
    printf("  libhttpie -> libresty -> libcurl\n\n");

    curl_global_init(CURL_GLOBAL_DEFAULT);

    demo_resty_direct();
    demo_httpie_layer();

    curl_global_cleanup();

    print_separator("Done");
    return 0;
}
