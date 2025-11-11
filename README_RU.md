# SDL3_IMGUI

[![Language](https://img.shields.io/badge/Language-English-blue)](README.md) [![Language](https://img.shields.io/badge/Язык-Русский-red)](README_RU.md)

![C++23](https://img.shields.io/badge/C%2B%2B-23-00599C?logo=cplusplus) ![CMake](https://img.shields.io/badge/CMake-3.25+-064F8C?logo=cmake) ![SDL3](https://img.shields.io/badge/SDL-3-blue) ![ImGui](https://img.shields.io/badge/ImGui-Latest-green)

Шаблон проекта на C++23 с использованием SDL3 и Dear ImGui.

## Описание

Это стартовый шаблон для создания приложений с SDL3 для мультимедийных функций и Dear ImGui для графического интерфейса. Проект использует современные возможности C++23 и CMake для конфигурации сборки.

## Возможности

- **SDL3** - Кроссплатформенная мультимедийная библиотека
- **Dear ImGui** - Библиотека графического интерфейса в стиле immediate mode
- **EnTT v3.15.0** - Быстрая и надёжная ECS
- **C++23** - Современный стандарт C++
- **CMake** - Система сборки с поддержкой пресетов
- **Кроссплатформенность** - Поддержка Windows, Linux и macOS

## Требования

- CMake 3.25.1 или выше
- Компилятор с поддержкой C++23 (MSVC, GCC, Clang)
- Система сборки Ninja (опционально, но рекомендуется)

## Сборка проекта

### Используя пресеты CMake

```bash
# Конфигурация
cmake --preset debug

# Сборка
cmake --build --preset debug

# Тесты (если добавлены тестовые цели)
ctest --preset debug
```

Доступны также пресеты: `release`, `relwithdebinfo`.

### Ручная сборка

```bash
# Создание директории сборки
mkdir build
cd build

# Конфигурация
cmake ..

# Сборка
cmake --build .
```

## Запуск приложения

### Windows

Запустите пакетный скрипт:
```bash
run_debug.bat
```

Или запустите напрямую:
```bash
cmake-build-debug\src\Debug\SDL3_IMGUI.exe
```

### Linux/macOS

```bash
./cmake-build-debug/src/SDL3_IMGUI
```

## Структура проекта

```
SDL3_IMGUI/
├── vendor/             # Сторонние библиотеки
│   ├── imgui/          # Библиотека Dear ImGui
│   └── SDL/            # Библиотека SDL3
├── src/                # Исходный код
│   ├── main.cpp        # Главное приложение
│   ├── color.hpp       # Определения цветов
│   └── CMakeLists.txt  # Конфигурация сборки исходников
├── CMakeLists.txt      # Корневая конфигурация сборки
├── CMakePresets.json   # Пресеты CMake (конфигурация/сборка/тесты)
├── CMakeUserPresets.json # Пользовательские пресеты (локально, игнорируются git)
├── tools/diagnostics.ps1 # Диагностический скрипт PowerShell
├── .gitignore          # Правила игнорирования Git
├── README.md           # Документация (английская)
├── README_RU.md        # Этот файл
├── DEVELOPMENT.md      # Руководство для разработчиков
└── run_debug.bat       # Скрипт запуска для Windows
```

**Примечание:** Следующие файлы генерируются автоматически и игнорируются git:
- `imgui.ini` - Настройки окон ImGui (создается при первом запуске)
- `CMakeUserPresets.json` - Пользовательские настройки CMake

## Конфигурация

Проект использует пресеты CMake для простой конфигурации:

- **debug** - Отладочная сборка с отладочными символами
- **release** - Оптимизированная релизная сборка
- **relwithdebinfo** - Релиз с отладочной информацией

Для каждого конфигурационного пресета присутствуют соответствующие пресеты сборки и тестов.

Просмотр всех пресетов:
```bash
cmake --list-presets=all
```

## Зависимости

Все зависимости включены в директорию `vendor`:

- **SDL3** - Последняя версия из репозитория
- **Dear ImGui** - Последняя версия с бэкендом SDL3
- **EnTT** - ECS библиотека

## Диагностика и утилиты

Скрипт `tools/diagnostics.ps1` помогает быстро проверить состояние окружения:

Примеры:
```bash
# Показать первые строки CMakePresets.json
powershell -NoProfile -ExecutionPolicy Bypass -File tools/diagnostics.ps1 -Head

# Проверить валидность JSON
powershell -NoProfile -File tools/diagnostics.ps1 -JsonValidate

# Красивый вывод JSON
powershell -NoProfile -File tools/diagnostics.ps1 -JsonPretty

# Список пресетов
powershell -NoProfile -File tools/diagnostics.ps1 -ListPresets

# Версия cmake
powershell -NoProfile -File tools/diagnostics.ps1 -CMakeVersion
```

PowerShell 5.1 не поддерживает оператор `&&`. Используйте `;` или обновитесь до PowerShell 7+.

## Решение проблем

### Ошибка "DLL не найдена" (Windows)

Если вы получаете ошибку о том, что DLL не найдена, убедитесь, что `SDL3.dll` скопирована в ту же директорию, что и исполняемый файл. Система сборки должна делать это автоматически, но вы также можете выполнить:

```bash
copy cmake-build-debug\vendor\SDL\Debug\SDL3.dll cmake-build-debug\src\Debug\
```

## Лицензия

Этот шаблон предоставляется как есть. Пожалуйста, ознакомьтесь с лицензиями включенных библиотек:
- SDL3: [Лицензия Zlib](vendor/SDL/LICENSE.txt)
- Dear ImGui: [Лицензия MIT](vendor/imgui/LICENSE.txt)
- EnTT: [Лицензия MIT](vendor/entt/LICENSE)

## Участие в разработке

Не стесняйтесь отправлять issues и запросы на улучшение!

## Автор

**Игорь Унгурьянов** (он же **Igrom**)

Создано как стартовый шаблон для проектов на SDL3 и ImGui.

---

© 2025 Игорь Унгурьянов (Igrom)
