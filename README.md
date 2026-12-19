# hello-cpp
Simple HelloWorld aplication in C++

## Get
```sh
git clone --recurse-submodules https://github.com/dastamu/hello-cpp
git clone --recurse-submodules git@github.com:dastamu/hello-cpp.git
```

## Dependences
### MSYS2 MSYS
```sh
pacman -Syu
pacman -S gcc
```
### MSYS2 MINGW64
```sh
pacman -Syu
pacman -S --needed base-devel mingw-w64-x86_64-toolchain
```
### MSYS2 UCRT64
```sh
pacman -Syu
pacman -S --needed base-devel mingw-w64-ucrt-x86_64-toolchain
```
### MSYS2 CLANG64
```sh
pacman -Syu
# full 1841,96 MiB
pacman -S --needed base-devel mingw-w64-clang-x86_64-toolchain
# minimal 896,99 MiB
pacman -S mingw-w64-clang-x86_64-gcc-compat
```
### EL 8/9/10
```sh
sudo dnf update
sudo dnf install g++
```
### Debian 11/12/13
```sh
sudo apt update
sudo apt upgrade
sudo apt install g++
```
### Arch
```sh
g++
make
cmake
xmake
```

## Build
```sh
./build.sh
'Build - c++26: 1782ms, c++23: 1795ms, c++20: 1038ms, c++17: 899ms, c++14: 858ms, c++11: 813ms, c++03: 825ms, c++98: 761ms, done'

# or

xmake f -m release
xmake

# or
cmake -S . -B .build-cmake
cmake --build .build-cmake
```
## Running
```sh
./.build-g++/hello_c++??

# or

xmake run

# or

./.build-cmake/hello-cpp
```

## License
[License](LICENSE) MIT

## Author
**dastamu** - [Profil GitHub](https://github.com/dastamu)
