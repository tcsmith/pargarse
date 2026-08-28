
option(ENABLE_ASAN      "Turn AddressSanitizer on" OFF)
option(ENABLE_UBSAN     "Turn UndefinedBehaviorSanitizer on" OFF)
option(ENABLE_TSAN      "Turn ThreadSanitizer on" OFF)

if(ENABLE_ASAN)
    message(STATUS "ASan enabled")
    add_compile_options(
        "$<$<CXX_COMPILER_ID:MSVC>:/fsanitize=address>"
        "$<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-fsanitize=address;-fno-omit-frame-pointer;-mno-omit-leaf-frame-pointer>"
    )
    add_link_options(
        "$<$<CXX_COMPILER_ID:MSVC>:/fsanitize=address>"
        "$<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-fsanitize=address>"
    )
endif()
if(ENABLE_UBSAN AND (NOT MSVC))     # MSVC does not support UBSan
    message(STATUS "UBSan enabled")
    add_compile_options(-fsanitize=undefined -fno-sanitize-recover=undefined -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer)
    add_link_options(-fsanitize=undefined)
endif()
if(ENABLE_TSAN AND (NOT MSVC))     # MSVC does not support TSAN
    message(STATUS "TSan enabled")
    add_compile_options(-fsanitize=thread -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer)
    add_link_options(-fsanitize=thread)
endif()
