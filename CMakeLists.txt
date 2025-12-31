cmake_minimum_required(VERSION 3.21)

project(library-template VERSION 0.1.0 LANGUAGES CXX)

add_library(library-template INTERFACE)
add_library(library-template::library-template ALIAS library-template)

target_compile_features(library-template INTERFACE cxx_std_20)

target_include_directories(library-template INTERFACE
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:include>
)

target_compile_options(library-template INTERFACE
    -Wall -Wextra -Wpedantic
)

include(GNUInstallDirs)

install(TARGETS library-template
    EXPORT library-templateTargets
)

install(DIRECTORY include/
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

install(EXPORT library-templateTargets
    NAMESPACE library-template::
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/library-template
)
