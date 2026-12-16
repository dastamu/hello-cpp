cmake_minimum_required(VERSION 3.15)

get_filename_component(PROJ_NAME ${CMAKE_CURRENT_SOURCE_DIR} NAME)
project(${PROJ_NAME} VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(${PROJ_NAME}
    src/hello.cpp
)

add_subdirectory(libs/llogg)
target_link_libraries(${PROJ_NAME} PRIVATE llogg)

target_include_directories(${PROJ_NAME} PRIVATE src)
