# Compiler and flags
CC      := cc

# Directories
SRC_DIR   := src
BUILD_DIR := build
BIN_DIR   := bin

# Sources and objects
TARGET := $(BIN_DIR)/gstreamer-hello-world

GSTREAMER_PATH       := /Library/Frameworks/GStreamer.framework/Versions/1.0/bin
GSTREAMER_PKG_CONFIG := /Library/Frameworks/GStreamer.framework/Versions/1.0/lib/pkgconfig

PWD = $(shell pwd)

export PATH := $(GSTREAMER_PATH):$(PATH)
export PKG_CONFIG_PATH := $(GSTREAMER_PKG_CONFIG)

# -------------------------------
# Phony targets
# -------------------------------
.PHONY: all clean dirs

# Default target
all: dirs $(TARGET)

# Create build directories if they don't exist
dirs:
	@mkdir -p $(BUILD_DIR) $(BIN_DIR)

cflags: dirs
	pkgconf --cflags gstreamer-1.0 > $(BUILD_DIR)/cflags.txt

lib: dirs
	pkgconf --libs gstreamer-1.0 > $(BUILD_DIR)/lib.txt 

compile_commands_json: cflags lib
	echo '[{ \
        "directory": "$(PWD)", \
        "command": "$(CC) $(shell cat $(BUILD_DIR)/cflags.txt) $(SRC_DIR)/gstreamer-hello-world.c -o $(TARGET) $(shell cat $(BUILD_DIR)/lib.txt)", \
        "file": "src/gstreamer-hello-world.c" \
      }]' > compile_commands.json

# Link the final executable
$(TARGET): $(SRC_DIR)/gstreamer-hello-world.c | dirs cflags lib
	$(CC) @$(BUILD_DIR)/cflags.txt $(SRC_DIR)/gstreamer-hello-world.c -o $(TARGET) @$(BUILD_DIR)/lib.txt 

# Clean build artifacts
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

run: $(TARGET)
	./bin/gstreamer-hello-world

# Optional: show variables for debugging
print-%:
	@echo '$*=$($*)'
