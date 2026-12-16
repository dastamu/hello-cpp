set_project("hello-cpp")
set_version("1.0.0")

set_languages("c++20")
add_rules("mode.debug", "mode.release")
set_config("builddir", ".build-xmake")

target("hello-cpp")
    set_kind("binary")
    add_files("src/hello.cpp")
