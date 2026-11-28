CC      := gcc
CFLAGS  := -Wall -Wextra -O0 -g
BIN_DIR := bin
SRC_DIR := src

PROGRAMS := process_creation linker_demo simple_program

all: $(addprefix $(BIN_DIR)/,$(PROGRAMS))

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

$(BIN_DIR)/process_creation: $(SRC_DIR)/process_creation.c | $(BIN_DIR)
	$(CC) $(CFLAGS) $< -o $@

$(BIN_DIR)/linker_demo: $(SRC_DIR)/file1.c $(SRC_DIR)/file2.c | $(BIN_DIR)
	$(CC) $(CFLAGS) $^ -o $@

$(BIN_DIR)/simple_program: $(SRC_DIR)/simple_program.c | $(BIN_DIR)
	$(CC) $(CFLAGS) $< -o $@

run-process: $(BIN_DIR)/process_creation
	./$(BIN_DIR)/process_creation

run-linker: $(BIN_DIR)/linker_demo
	./$(BIN_DIR)/linker_demo

run-simple: $(BIN_DIR)/simple_program
	./$(BIN_DIR)/simple_program

run-ldd: $(BIN_DIR)/simple_program
	ldd $(BIN_DIR)/simple_program

run-shell:
	bash scripts/lab5_shell_exercises.sh

run: run-process run-linker run-simple run-ldd

clean:
	rm -rf $(BIN_DIR)

.PHONY: all run run-process run-linker run-simple run-ldd run-shell clean