@echo off
REM Script to run Debug version of SDL3_IMGUI application

REM Copy SDL3.dll if it doesn't exist
if not exist "cmake-build-debug\src\Debug\SDL3.dll" (
    echo Copying SDL3.dll to Debug folder...
    copy "cmake-build-debug\vendor\SDL\Debug\SDL3.dll" "cmake-build-debug\src\Debug\SDL3.dll"
)

REM Launch the application
echo Running SDL3_IMGUI...
cmake-build-debug\src\Debug\SDL3_IMGUI.exe

pause

