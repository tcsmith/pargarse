#pragma once
#include <meta>

namespace pargarse {

    auto parse(int argc, char** argv) -> void;

    struct args;

    consteval {

        std::meta::define_aggregate(^^args, {
                std::meta::data_member_spec(^^std::string, {.name = "x"}),
        });
    }

} // namespace: pargarse
