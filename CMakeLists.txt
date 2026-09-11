cmake_minimum_required(VERSION 3.28)

set(TARGET_PLATFORM "DESKTOP" CACHE STRING "Target Platform")
# NOTE: add additional platforms to this list
set_property(CACHE TARGET_PLATFORM PROPERTY STRINGS DESKTOP)

project(pargarse
    VERSION 0.1.0 
    DESCRIPTION "Argument parser inspired by Python's argparse library"
    LANGUAGES CXX 
)

set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")

message(STATUS "Project: ${PROJECT_NAME}")
message(STATUS "Version: ${PROJECT_VERSION}")
message(STATUS "Descripton: ${PROJECT_DESCRIPTION}")
message(STATUS "Platform: ${TARGET_PLATFORM}")
message(STATUS "Source dir: ${PROJECT_SOURCE_DIR}")
message(STATUS "Binary dir: ${PROJECT_BINARY_DIR}")
message(STATUS "Runtime output dir: ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}")
message(STATUS "Library output dir: ${CMAKE_LIBRARY_OUTPUT_DIRECTORY}")
message(STATUS "Archive output dir: ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY}")
message(STATUS "Compiler ID: ${CMAKE_CXX_COMPILER_ID}")
message(STATUS "Compiler version: ${CMAKE_CXX_COMPILER_VERSION}")
message(STATUS "C++ Standard: ${CMAKE_CXX_STANDARD}")
message(STATUS "C++ Standard Required: ${CMAKE_CXX_STANDARD_REQUIRED}")
message(STATUS "C++ Extensions: ${CMAKE_CXX_EXTENSIONS}")
message(STATUS "Build Type: ${CMAKE_BUILD_TYPE}")

if(CMAKE_EXPORT_COMPILE_COMMANDS)
    file(CREATE_LINK
        ${CMAKE_BINARY_DIR}/compile_commands.json
        ${CMAKE_SOURCE_DIR}/build/compile_commands.json
        COPY_ON_ERROR SYMBOLIC
    )
endif()

option(ENABLE_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" OFF)

add_library(pargarse_warnings INTERFACE)
target_compile_options(pargarse_warnings INTERFACE
    "$<$<CXX_COMPILER_FRONTEND_VARIANT:MSVC>:/W4;/permissive->"
    "$<$<AND:$<COMPILE_LANG_AND_ID:CXX,Clang,AppleClang,GNU>,$<NOT:$<CXX_COMPILER_FRONTEND_VARIANT:MSVC>>>:-Wall;-Wextra;-Wno-missing-field-initializers>"
    "$<$<AND:$<BOOL:${ENABLE_WARNINGS_AS_ERRORS}>,$<CXX_COMPILER_FRONTEND_VARIANT:MSVC>>:/WX>"
    "$<$<AND:$<BOOL:${ENABLE_WARNINGS_AS_ERRORS}>,$<COMPILE_LANG_AND_ID:CXX,Clang,AppleClang,GNU>,$<NOT:$<CXX_COMPILER_FRONTEND_VARIANT:MSVC>>>:-Werror>"
)

include(cmake/sanitizers.cmake)
include(cmake/reflection.cmake)

add_library(pargarse STATIC)

target_include_directories(pargarse
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_sources(pargarse
    PRIVATE
        src/pargarse.cpp
)

target_link_libraries(pargarse PRIVATE pargarse_warnings)

include(CTest)
if(BUILD_TESTING)
    add_subdirectory(tests)
endif()
