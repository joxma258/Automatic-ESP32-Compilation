CMAKE_BUILD_DIR ?= build

.PHONY: all clean

all:
	cmake -S . -B $(CMAKE_BUILD_DIR)
	cmake --build $(CMAKE_BUILD_DIR)

clean:
	rm -rf $(CMAKE_BUILD_DIR)
	@echo "Clean complete"
