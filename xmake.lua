set_project("hello-cpp")
set_version("1.0.0")

set_languages("c++20")
add_rules("mode.debug", "mode.release")
set_config("builddir", ".build-xmake")

target("llogg")
    set_kind("static")
    add_files("libs/llogg/llogg.cpp")
    add_includedirs("libs/llogg", {public = true})

target("hello-cpp")
    set_kind("binary")
    add_files("src/hello.cpp")
    add_includedirs("src")
    add_deps("llogg")

