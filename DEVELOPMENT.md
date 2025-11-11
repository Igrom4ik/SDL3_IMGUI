# Development Guide

## Code Style

This project uses modern C++23 features. Follow these guidelines:

- Use `auto` for type inference where appropriate
- Prefer `constexpr` for compile-time constants
- Use structured bindings when applicable
- Follow RAII principles

## Build Configurations

### Debug
- Includes debug symbols
- No optimizations
- Assertions enabled

### Release
- Full optimizations
- No debug symbols
- Assertions disabled

### RelWithDebInfo
- Optimizations enabled
- Debug symbols included
- Good for profiling

## Adding New Source Files

1. Add the file to `src/` directory
2. Update `src/CMakeLists.txt`:
   ```cmake
   set(PROJECT_SOURCES
       main.cpp
       color.hpp
       your_new_file.cpp  # Add here
   )
   ```
3. Rebuild the project

## ImGui Usage

The project includes ImGui demo window. To add your own UI:

```cpp
// In main loop
ImGui::Begin("My Window");
ImGui::Text("Hello, World!");
ImGui::End();
```

## SDL3 Resources

- [SDL3 Wiki](https://wiki.libsdl.org/)
- [SDL3 GitHub](https://github.com/libsdl-org/SDL)
- [SDL3 API Reference](https://wiki.libsdl.org/SDL3/APIByCategory)

## ImGui Resources

- [ImGui Wiki](https://github.com/ocornut/imgui/wiki)
- [ImGui Demo](https://github.com/ocornut/imgui/blob/master/imgui_demo.cpp)
- [ImGui Manual](https://github.com/ocornut/imgui/blob/master/docs/README.md)

## CMake Tips

### Regenerate build files
```bash
cmake --preset debug --fresh
```

### Clean build
```bash
cmake --build --preset debug --clean-first
```

### Verbose build output
```bash
cmake --build --preset debug --verbose
```

## Debugging

### Visual Studio
- Open `cmake-build-debug/SDL3_IMGUI.sln`
- Set SDL3_IMGUI as startup project
- Press F5 to debug

### CLion
- Configurations are automatically detected
- Select "SDL3_IMGUI | Debug" configuration
- Press Shift+F9 to debug

### VSCode
Add this to `.vscode/launch.json`:
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Debug SDL3_IMGUI",
      "type": "cppvsdbg",
      "request": "launch",
      "program": "${workspaceFolder}/cmake-build-debug/src/Debug/SDL3_IMGUI.exe",
      "args": [],
      "stopAtEntry": false,
      "cwd": "${workspaceFolder}",
      "environment": [],
      "console": "externalTerminal"
    }
  ]
}
```

## Common Issues

### Issue: CMake can't find SDL3
**Solution**: Make sure you're using CMake 3.25.1 or higher and SDL3 is in the `vendor/SDL` directory.

### Issue: Linking errors
**Solution**: Clean the build directory and reconfigure:
```bash
rm -rf cmake-build-debug
cmake --preset debug
```

### Issue: ImGui headers not found
**Solution**: Check that ImGui is properly included in `vendor/imgui` and the backends are available.

## Performance Tips

1. **Release builds** - Always use Release configuration for final builds
2. **VSync** - SDL3 uses VSync by default, disable if needed
3. **ImGui optimization** - Use `ImGui::IsItemVisible()` to skip expensive rendering
4. **Profiling** - Use RelWithDebInfo build for accurate profiling

## Testing

Currently, no test framework is included. To add tests:

1. Add GoogleTest or Catch2 to `vendor`
2. Create `tests/` directory
3. Add test CMakeLists.txt
4. Enable tests in root CMakeLists.txt

## Continuous Integration

Example GitHub Actions workflow (`.github/workflows/build.yml`):

```yaml
name: Build

on: [push, pull_request]

jobs:
  build:
    runs-on: windows-latest
    steps:
    - uses: actions/checkout@v3
      with:
        submodules: recursive
    - name: Configure
      run: cmake --preset debug
    - name: Build
      run: cmake --build --preset debug
```

---

## Author

**Igor Unguryanov** (aka **Igrom**)

© 2025 Igor Unguryanov (Igrom)

