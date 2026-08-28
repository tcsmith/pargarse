#include <pargarse/pargarse.hpp>
#include <meta>
#include <print>

namespace pargarse {

enum class Color {
    red,
    green,
    blue
};

auto init() -> void {
    constexpr auto info = ^^Color;

    std::println("pargarse::init");
    std::println("{}", std::meta::display_string_of(info));
}

}
