# Production targets.
set (SOURCES
        ${CMAKE_CURRENT_SOURCE_DIR}/main.cpp
)

add_executable(KVApp ${SOURCES})
target_link_libraries(KVApp PRIVATE compiler_standard_20 compiler_warnings)
