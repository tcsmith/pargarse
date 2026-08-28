message(STATUS "Building pargarse tests")

add_executable(pargarse_tests)

target_sources(pargarse_tests
    PRIVATE
        tests.cpp
)

target_link_libraries(pargarse_tests PRIVATE pargarse)
target_link_libraries(pargarse_tests PRIVATE pargarse_warnings)

add_test(NAME pargarse_tests COMMAND pargarse_tests)
