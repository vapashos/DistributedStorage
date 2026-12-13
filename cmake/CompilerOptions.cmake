# Configure compiler warning settings and other options for the project
include_guard(GLOBAL)
option(ENABLE_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" OFF)

add_library(compiler_standard_20 INTERFACE)
target_compile_features(compiler_standard_20 INTERFACE cxx_std_20)

add_library(compiler_warnings INTERFACE)

if(CMAKE_CXX_COMPILER_ID IN_LIST allowed_compilers)
    target_compile_options(compiler_warnings INTERFACE
    -Wall
    -Wextra
    -Wpedantic
    -Wconversion
    -Wshadow
    $<$<BOOL:${ENABLE_WARNINGS_AS_ERRORS}>:-Werror> )
endif()