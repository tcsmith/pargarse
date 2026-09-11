#include <pargarse/pargarse.hpp>
#include <meta>
#include <cstddef>
#include <print>
#include <span>
#include <string_view>
#include <ranges>
#include <algorithm>



namespace pargarse {

    namespace {

        void parse_arg(std::string_view str) {
            std::println("parsing arg: '{}'", str);
        }

    }

    enum class Color {
        red,
        green,
        blue
    };

    auto parse(int argc, char** argv) -> void {
        constexpr auto info = ^^Color;

        std::println("pargarse::parse");
        std::println("{}", std::meta::display_string_of(info));

        auto args = 
            std::span<char*>{argv, static_cast<std::size_t>(argc)}
            | std::views::transform([](char* arg) { return std::string_view{arg}; });
        std::ranges::for_each(args, parse_arg);
    }

} // namespace: pargarse
