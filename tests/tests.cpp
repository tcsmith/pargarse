#include <pargarse/pargarse.hpp>
#include <print>
#include <string>

auto main(int argc, char** argv) -> int {
    pargarse::parse(argc, argv);
    pargarse::args args;
    args.x = "this is from the cpp ref example...";
    std::println("args::x '{}'", args.x);
}
