/**
 * Example program using libhttpie
 * Demonstrates the HTTP client API built on curl
 */

#include "httpie.h"
#include "curl.h"
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    httpie_client_t *client;
    httpie_response_t *response;

    printf("=== libhttpie Example ===\n\n");

    curl_global_init(CURL_GLOBAL_DEFAULT);

    client = httpie_new();
    if (!client) {
        fprintf(stderr, "Failed to create client\n");
        return 1;
    }

    httpie_set_timeout(client, 10);
    httpie_set_user_agent(client, "libhttpie/" HTTPIE_VERSION_STRING);
    httpie_set_header(client, "Accept", "application/json");

    printf("1. GET Request to httpbingo.org/get\n");
    response = httpie_get(client, "https://httpbingo.org/get");
    if (response) {
        if (response->error) {
            printf("Error: %s\n", response->error);
        } else {
            printf("Status: %d\n", response->status_code);
            printf("Body:\n%s\n\n", response->body ? response->body : "(empty)");
        }
        httpie_response_free(response);
    }

    printf("2. POST Request to httpbingo.org/post\n");
    response = httpie_post(client, "https://httpbingo.org/post",
                          "{\"message\": \"Hello from libhttpie!\"}");
    if (response) {
        if (response->error) {
            printf("Error: %s\n", response->error);
        } else {
            printf("Status: %d\n", response->status_code);
            printf("Body:\n%s\n\n", response->body ? response->body : "(empty)");
        }
        httpie_response_free(response);
    }

    printf("3. PUT Request to httpbingo.org/put\n");
    response = httpie_put(client, "https://httpbingo.org/put",
                         "{\"data\": \"updated\"}");
    if (response) {
        if (response->error) {
            printf("Error: %s\n", response->error);
        } else {
            printf("Status: %d\n", response->status_code);
            printf("Body:\n%s\n\n", response->body ? response->body : "(empty)");
        }
        httpie_response_free(response);
    }

    printf("4. DELETE Request to httpbingo.org/delete\n");
    response = httpie_delete(client, "https://httpbingo.org/delete");
    if (response) {
        if (response->error) {
            printf("Error: %s\n", response->error);
        } else {
            printf("Status: %d\n", response->status_code);
            printf("Body:\n%s\n\n", response->body ? response->body : "(empty)");
        }
        httpie_response_free(response);
    }

    printf("5. Custom Request with Headers\n");
    const char *headers[] = {
        "Content-Type: application/json",
        "X-Custom-Header: custom-value"
    };
    response = httpie_request(client, "GET", "https://httpbingo.org/headers",
                             NULL, headers, 2);
    if (response) {
        if (response->error) {
            printf("Error: %s\n", response->error);
        } else {
            printf("Status: %d\n", response->status_code);
            printf("Body:\n%s\n\n", response->body ? response->body : "(empty)");
        }
        httpie_response_free(response);
    }

    httpie_free(client);
    curl_global_cleanup();

    printf("Done!\n");
    return 0;
}
