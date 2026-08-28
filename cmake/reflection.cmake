include(CheckCXXSourceCompiles)

set(CMAKE_REQUIRED_FLAGS "-std=c++26 -freflection")

check_cxx_source_compiles("
#include <meta>

struct Foo {};

constexpr auto info = ^^Foo;

int main() {}
"
CXX_SUPPORTS_REFLECTION
)

if(CXX_SUPPORTS_REFLECTION)
    message(STATUS "C++26 reflection supported")
    add_compile_options(-freflection)
else()
    message(FATAL_ERROR "C++26 reflection NOT supported")
endif()

unset(CMAKE_REQUIRED_FLAGS)
