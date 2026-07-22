CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -fPIC
AR = ar
ARFLAGS = rcs

SRC_DIR = .
OBJ_DIR = obj
LIB_DIR = lib
BIN_DIR = bin

# libresty - RESTful wrapper around libcurl
RESTY_LIB = $(LIB_DIR)/libresty.a
RESTY_OBJ = $(OBJ_DIR)/resty.o

# libhttpie - HTTPie-style library on top of libresty
HTTPIE_LIB = $(LIB_DIR)/libhttpie.a
HTTPIE_OBJ = $(OBJ_DIR)/httpie.o
JSON_FMT_OBJ = $(OBJ_DIR)/json_fmt.o

# Programs
EXAMPLE = $(BIN_DIR)/example
HTTPIE_CLI = $(BIN_DIR)/httpie
TIDY = $(BIN_DIR)/tidy

all: directories $(RESTY_LIB) $(HTTPIE_LIB) $(EXAMPLE) $(HTTPIE_CLI) $(TIDY)

directories:
	@mkdir -p $(OBJ_DIR) $(LIB_DIR) $(BIN_DIR)

# --- libresty (depends on libcurl) ---
$(RESTY_LIB): $(RESTY_OBJ)
	$(AR) $(ARFLAGS) $@ $^

$(OBJ_DIR)/resty.o: $(SRC_DIR)/resty.c $(SRC_DIR)/resty.h
	$(CC) $(CFLAGS) -c $< -o $@

# --- libhttpie (depends on libresty) ---
$(HTTPIE_LIB): $(HTTPIE_OBJ) $(JSON_FMT_OBJ)
	$(AR) $(ARFLAGS) $@ $^

$(OBJ_DIR)/httpie.o: $(SRC_DIR)/httpie.c $(SRC_DIR)/httpie.h $(SRC_DIR)/resty.h
	$(CC) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)/json_fmt.o: $(SRC_DIR)/json_fmt.c $(SRC_DIR)/json_fmt.h
	$(CC) $(CFLAGS) -c $< -o $@

# --- Programs ---
LDFLAGS = -L$(LIB_DIR) -L. -lcurl

$(EXAMPLE): $(SRC_DIR)/example.c $(HTTPIE_LIB) $(RESTY_LIB)
	$(CC) $(CFLAGS) -o $@ $< -L$(LIB_DIR) -lhttpie -lresty $(LDFLAGS)

$(HTTPIE_CLI): $(SRC_DIR)/httpie_cli.c $(HTTPIE_OBJ) $(JSON_FMT_OBJ)
	$(CC) $(CFLAGS) -D_GNU_SOURCE -o $@ $< $(HTTPIE_OBJ) $(JSON_FMT_OBJ) -L$(LIB_DIR) -lresty $(LDFLAGS)

$(TIDY): $(SRC_DIR)/tidy.c $(HTTPIE_LIB) $(RESTY_LIB)
	$(CC) $(CFLAGS) -o $@ $< -L$(LIB_DIR) -lhttpie -lresty $(LDFLAGS)

clean:
	rm -rf $(OBJ_DIR) $(LIB_DIR) $(BIN_DIR)

install: $(RESTY_LIB) $(HTTPIE_LIB)
	@echo "Installing libraries..."
	@mkdir -p /usr/local/lib /usr/local/include
	cp $(RESTY_LIB) /usr/local/lib/
	cp $(HTTPIE_LIB) /usr/local/lib/
	cp $(SRC_DIR)/resty.h /usr/local/include/
	cp $(SRC_DIR)/httpie.h /usr/local/include/
	cp $(SRC_DIR)/json_fmt.h /usr/local/include/

uninstall:
	rm -f /usr/local/lib/libresty.a
	rm -f /usr/local/lib/libhttpie.a
	rm -f /usr/local/include/resty.h
	rm -f /usr/local/include/httpie.h
	rm -f /usr/local/include/json_fmt.h

.PHONY: all clean install uninstall directories
