cmake_minimum_required(VERSION 3.20)

project(hello
    VERSION 1.0.0
    DESCRIPTION "A tiny greeting utility"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

include(GNUInstallDirs)

add_executable(hello hello.cpp)

target_compile_options(hello PRIVATE
    -Wall
    -Wextra
    -Wpedantic
)

target_compile_definitions(hello PRIVATE
    HELLO_VERSION="${PROJECT_VERSION}"
)

install(TARGETS hello
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

install(FILES hello.1
    DESTINATION ${CMAKE_INSTALL_MANDIR}/man1
)
