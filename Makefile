CC=gcc
CFLAGS=-std=c11 -Wall -Wextra -Wpedantic -Iinclude
SRC=src/main.c src/shell.c src/builtins.c
OBJ=$(SRC:.c=.o)
TARGET=mini_shell

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^

clean:
	rm -f $(OBJ) $(TARGET)

test: $(TARGET)
	sh tests/smoke.sh

.PHONY: all clean test
