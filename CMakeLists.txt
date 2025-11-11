cmake_minimum_required(VERSION 3.25.1)
project(SDL3_IMGUI VERSION 1.0.0 LANGUAGES CXX)

# Project settings
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Add third-party libraries
add_subdirectory(vendor)

# Add main project
add_subdirectory(src)
