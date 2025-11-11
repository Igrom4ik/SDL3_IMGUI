# Third-party libraries

# SDL3 - multimedia library
add_subdirectory(SDL)

# ImGui - graphical user interface library
set(IMGUI_DIR ${CMAKE_CURRENT_SOURCE_DIR}/imgui)

add_library(imgui STATIC
    ${IMGUI_DIR}/imgui.cpp
    ${IMGUI_DIR}/imgui_demo.cpp
    ${IMGUI_DIR}/imgui_draw.cpp
    ${IMGUI_DIR}/imgui_tables.cpp
    ${IMGUI_DIR}/imgui_widgets.cpp
    ${IMGUI_DIR}/backends/imgui_impl_sdl3.cpp
    ${IMGUI_DIR}/backends/imgui_impl_sdlrenderer3.cpp
)

target_include_directories(imgui PUBLIC
    ${IMGUI_DIR}
    ${IMGUI_DIR}/backends
)

target_link_libraries(imgui PUBLIC SDL3::SDL3)

add_library(ImGui::ImGui ALIAS imgui)

# EnTT - Entity Component System library (header-only, single-header version)
set(ENTT_DIR ${CMAKE_CURRENT_SOURCE_DIR}/entt_minimal)

add_library(entt INTERFACE)

target_include_directories(entt INTERFACE
    ${ENTT_DIR}/include
)

add_library(EnTT::EnTT ALIAS entt)
