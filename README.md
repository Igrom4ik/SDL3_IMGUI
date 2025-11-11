# SDL3_IMGUI

[![Language](https://img.shields.io/badge/Language-English-blue)](README.md) [![Language](https://img.shields.io/badge/Язык-Русский-red)](README_RU.md)

![C++23](https://img.shields.io/badge/C%2B%2B-23-00599C?logo=cplusplus) ![CMake](https://img.shields.io/badge/CMake-3.25+-064F8C?logo=cmake) ![SDL3](https://img.shields.io/badge/SDL-3-blue) ![ImGui](https://img.shields.io/badge/ImGui-Latest-green)

A C++23 project template using SDL3 and Dear ImGui.

## Description

This is a starter template for creating applications with SDL3 for multimedia functionality and Dear ImGui for graphical user interface. The project uses modern C++23 features and CMake for build configuration.

## Features

- **SDL3** - Cross-platform multimedia library
- **Dear ImGui** - Immediate mode GUI library
- **EnTT v3.15.0** - Fast and reliable Entity Component System (ECS)
- **C++23** - Modern C++ standard
- **CMake** - Build system with presets support
- **Cross-platform** - Supports Windows, Linux, and macOS

## Requirements

- CMake 3.25.1 or higher
- C++23 compatible compiler (MSVC, GCC, Clang)
- Ninja build system (optional, but recommended)

## Building the Project

### Using CMake Presets

```bash
# Configure
cmake --preset debug

# Build
cmake --build --preset debug

# Tests (if test targets are present)
ctest --preset debug
```

Other presets: `release`, `relwithdebinfo` (each with corresponding build & test presets).

### Manual Build

```bash
# Create build directory
mkdir build
cd build

# Configure
cmake ..

# Build
cmake --build .
```

## Running the Application

### Windows

Run the provided batch script:
```bash
run_debug.bat
```

Or run directly:
```bash
cmake-build-debug\src\Debug\SDL3_IMGUI.exe
```

### Linux/macOS

```bash
./cmake-build-debug/src/SDL3_IMGUI
```

## Project Structure

```
SDL3_IMGUI/
├── vendor/             # Third-party libraries
│   ├── imgui/          # Dear ImGui library
│   └── SDL/            # SDL3 library
├── src/                # Source code
│   ├── main.cpp        # Main application
│   ├── color.hpp       # Color definitions
│   └── CMakeLists.txt  # Source build config
├── CMakeLists.txt      # Root build config
├── CMakePresets.json   # CMake presets (configure/build/test)
├── CMakeUserPresets.json # User-specific presets (git ignored)
├── tools/diagnostics.ps1 # Diagnostic PowerShell script
├── .gitignore          # Git ignore rules
├── README.md           # This file (English)
├── README_RU.md        # Russian documentation
├── DEVELOPMENT.md      # Development guide
└── run_debug.bat       # Windows run script
```

**Note:** The following files are auto-generated and git-ignored:
- `imgui.ini` - ImGui window settings (created on first run)
- `CMakeUserPresets.json` - User-specific CMake settings

## Configuration

The project uses CMake presets for easy configuration:

- **debug** - Debug build with debug symbols
- **release** - Optimized release build
- **relwithdebinfo** - Release with debug info

Each configure preset has matching build and test presets.

List all presets:
```bash
cmake --list-presets=all
```

## Dependencies

All dependencies are included in the `vendor` directory:

- **SDL3** - Latest version from repository
- **Dear ImGui** - Latest version with SDL3 backend
- **EnTT** - ECS library

## Diagnostics & Utilities

Use `tools/diagnostics.ps1` to quickly inspect environment:

Examples:
```bash
# Show first lines of CMakePresets.json
powershell -NoProfile -ExecutionPolicy Bypass -File tools/diagnostics.ps1 -Head

# Validate JSON
powershell -NoProfile -File tools/diagnostics.ps1 -JsonValidate

# Pretty-print JSON
powershell -NoProfile -File tools/diagnostics.ps1 -JsonPretty

# List presets
powershell -NoProfile -File tools/diagnostics.ps1 -ListPresets

# CMake version
powershell -NoProfile -File tools/diagnostics.ps1 -CMakeVersion
```

PowerShell 5.1 does not support `&&` operator; use `;` or upgrade to PowerShell 7+.

## Troubleshooting

### DLL Not Found Error (Windows)

If you get a DLL not found error, make sure `SDL3.dll` is copied to the same directory as the executable. The build system should do this automatically, but you can also run:

```bash
copy cmake-build-debug\vendor\SDL\Debug\SDL3.dll cmake-build-debug\src\Debug\
```

## License

This template is provided as-is. Please check the licenses of included libraries:
- SDL3: [Zlib License](vendor/SDL/LICENSE.txt)
- Dear ImGui: [MIT License](vendor/imgui/LICENSE.txt)
- EnTT: [MIT License](vendor/entt/LICENSE)

## Contributing

Feel free to submit issues and enhancement requests!

## Author

**Igor Unguryanov** (aka **Igrom**)

---

© 2025 Igor Unguryanov (Igrom)

Created as a starter template for SDL3 and ImGui projects.
