/**
 * @file main.cpp
 * @brief SDL3 and ImGui application entry point
 * @author Igor Unguryanov (Igrom)
 * @date 2025
 */

#include "SDL3/SDL.h"
#include "SDL3/SDL_render.h"
#include "SDL3/SDL_video.h"
#include "imgui.h"
#include "imgui_impl_sdl3.h"
#include "imgui_impl_sdlrenderer3.h"
#include "entt.hpp"

/**
 * @brief Initialize SDL3 window and renderer
 *
 * Creates a window with SDL3 renderer for graphics output.
 * Initializes video and event subsystems.
 *
 * @param[out] window Pointer to SDL_Window pointer to be initialized
 * @param[out] renderer Pointer to SDL_Renderer pointer to be initialized
 * @return true if initialization successful, false otherwise
 *
 * @note Window is created with resizable flag
 * @see SDL_Init, SDL_CreateWindowAndRenderer
 */
auto init(SDL_Window **window, SDL_Renderer **renderer) -> bool {
  if (!SDL_Init(SDL_INIT_VIDEO | SDL_INIT_EVENTS)) {
    SDL_Log("Failed to initialize SDL: %s", SDL_GetError());
    return false;
  }

  bool success = SDL_CreateWindowAndRenderer(
      "SDL3_IMGUI", 600, 500, SDL_WINDOW_RESIZABLE, window, renderer);

  if (!success) {
    SDL_Log("Failed to create window and renderer: %s", SDL_GetError());
    return false;
  }

  return true;
}

/**
 * @brief Initialize Dear ImGui context and settings
 *
 * Sets up ImGui with SDL3 renderer backend, configures input handling,
 * and applies display scaling for high-DPI screens.
 *
 * @param[in] window SDL window for ImGui context
 * @param[in] renderer SDL renderer for ImGui rendering
 *
 * @note Enables keyboard and gamepad navigation
 * @note Automatically scales UI based on display DPI
 * @see ImGui::CreateContext, ImGui_ImplSDL3_InitForSDLRenderer
 */
auto init_imgui(SDL_Window *window, SDL_Renderer *renderer) -> void {
  IMGUI_CHECKVERSION();
  ImGui::CreateContext();

  ImGuiIO &io = ImGui::GetIO();
  io.ConfigFlags |= ImGuiConfigFlags_NavEnableKeyboard;
  io.ConfigFlags |= ImGuiConfigFlags_NavEnableGamepad;

  float main_scale = SDL_GetDisplayContentScale(SDL_GetPrimaryDisplay());
  ImGuiStyle &style = ImGui::GetStyle();
  style.ScaleAllSizes(main_scale);

  io.Fonts->AddFontDefault();

  ImGui_ImplSDL3_InitForSDLRenderer(window, renderer);
  ImGui_ImplSDLRenderer3_Init(renderer);
}

/**
 * @brief Main application entry point
 *
 * Initializes SDL3 and ImGui, runs the main event loop,
 * and performs cleanup on exit.
 *
 * @param argc Argument count (unused)
 * @param argv Argument values (unused)
 * @return 0 on success, -1 on initialization failure
 *
 * @note Press ESC or close window to exit
 * @see init, init_imgui
 */
int main(int argc, char *argv[]) {
  // Initialize SDL3 window and renderer
  SDL_Window *window;
  SDL_Renderer *renderer;

  if (!init(&window, &renderer)) {
    return -1;
  }

  // Initialize ImGui
  init_imgui(window, renderer);

  // Main application loop
  bool should_run{true};

  while (should_run) {
    SDL_Event e;

    // Process events
    if (SDL_PollEvent(&e)) {
      ImGui_ImplSDL3_ProcessEvent(&e);

      if (e.type == SDL_EVENT_QUIT) {
        should_run = false;
      }
      if (e.type == SDL_EVENT_KEY_DOWN && e.key.key == SDLK_ESCAPE) {
        should_run = false;
      }
    }

    // Start new ImGui frame
    ImGui_ImplSDLRenderer3_NewFrame();
    ImGui_ImplSDL3_NewFrame();
    ImGui::NewFrame();

    // Render ImGui demo window
    ImGui::ShowDemoWindow();

    // Render everything
    ImGui::Render();
    SDL_SetRenderDrawColor(renderer, 17, 17, 27, 255);
    SDL_RenderClear(renderer);
    ImGui_ImplSDLRenderer3_RenderDrawData(ImGui::GetDrawData(), renderer);
    SDL_RenderPresent(renderer);
  }

  // Cleanup
  SDL_DestroyRenderer(renderer);
  SDL_DestroyWindow(window);
  SDL_Quit();

  return 0;
}

