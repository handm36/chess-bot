CC := gcc
WARN     := -Wall -Wextra -Wshadow -Wformat=2 -Wstrict-prototypes \
            -Wmissing-prototypes -Wold-style-definition -Wundef \
            -Wpointer-arith -Wcast-align -Wwrite-strings -Wvla
CFLAGS := $(WARN) -g -I./src
LDFLAGS := 

SRC = $(wildcard src/*.c) 
OBJ = $(patsubst src/%.c, build/%.o, $(SRC))

TARGET = bot

all: $(TARGET)

build/%.o: src/%.c 
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET): $(OBJ)
	$(CC) $(OBJ) -o $@ $(LDFLAGS)

.PHONY: clean
clean:
	rm -rf build $(TARGET)
