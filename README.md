# Automatic ESP32 Compilation

This repository contains an automated ESP32 compilation setup with GitHub Actions.

## Directory Structure

```
Automatic ESP32 Compilation/
├── .github/
│   └── workflows/
│       └── build.yml          # GitHub Actions workflow
├── src/
│   └── main.c                 # Main source file
├── startup/
│   └── startup.c              # ESP32 startup code
├── linker/
│   └── linker.ld              # Linker script
├── CMakeLists.txt            # CMake build configuration
├── Makefile                   # Build wrapper for CMake
└── README.md                  # This file
```

## Building Locally

You can build the project with CMake:

```bash
cmake -S . -B build
cmake --build build
```

Alternatively, the existing `Makefile` now wraps the CMake build:

```bash
make all
```

## Cleaning

```bash
make clean
```

## Automatic Compilation

Push to the repository to trigger automatic compilation via GitHub Actions.
