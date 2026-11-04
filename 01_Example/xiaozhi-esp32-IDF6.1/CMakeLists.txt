cmake_minimum_required(VERSION 3.16)

# Long SDK/component include lists exceed Windows CreateProcess limits.
# Keep normal idf.py builds independent of shell-specific environment settings.
if(CMAKE_HOST_WIN32)
    set(CMAKE_NINJA_FORCE_RESPONSE_FILE ON)
endif()

set(PROJECT_VER "2.5.2")
add_compile_options(-Wno-missing-field-initializers)
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
idf_build_set_property(MINIMAL_BUILD ON)

# Regenerate the lossless prompts for normal idf.py builds as well as helper scripts.
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/tools/compress-prompts.py"
    "${CMAKE_CURRENT_SOURCE_DIR}/components/port_bsp/pcm_src/mode.pcm"
    "${CMAKE_CURRENT_SOURCE_DIR}/components/port_bsp/pcm_src/mode_1.pcm"
    "${CMAKE_CURRENT_SOURCE_DIR}/components/port_bsp/pcm_src/mode_2.pcm"
    "${CMAKE_CURRENT_SOURCE_DIR}/components/port_bsp/pcm_src/mode_3.pcm")
execute_process(COMMAND "${PYTHON}" "${CMAKE_CURRENT_SOURCE_DIR}/tools/compress-prompts.py"
    RESULT_VARIABLE prompt_result)
if(NOT prompt_result EQUAL 0)
    message(FATAL_ERROR "Failed to generate lossless mode prompts")
endif()

project(xiaozhi)
