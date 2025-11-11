# Main executable file

set(PROJECT_SOURCES
    main.cpp
        color.hpp
)

add_executable(${PROJECT_NAME} ${PROJECT_SOURCES})

# Link libraries
target_link_libraries(${PROJECT_NAME}
    PRIVATE
        SDL3::SDL3
        ImGui::ImGui
        EnTT::EnTT
)

# C++ standard
target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_23)

# Copy SDL3.dll to executable directory
add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
        $<TARGET_FILE:SDL3::SDL3>
        $<TARGET_FILE_DIR:${PROJECT_NAME}>
    COMMENT "Copying SDL3.dll to output directory"
)

