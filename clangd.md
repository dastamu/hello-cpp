# clangd
> Rules for clangd LLVM extention to see headers viewing of C++

Put file `.clangd` in project directory. To read paths use command `echo | g++ -xc++ -E -v -` and see `#include` section.

Example for `MSYS2 UCRT64`
```yaml
CompileFlags:
  Compiler: C:/bin/msys64/ucrt64/bin/g++.exe
  Add:
    - -target
    - x86_64-w64-windows-gnu
    - -isystem
    - C:/bin/msys64/ucrt64/bin/../lib/gcc/x86_64-w64-mingw32/16.2.0/../../../../include/c++/16.2.0
    - -isystem
    - C:/bin/msys64/ucrt64/bin/../lib/gcc/x86_64-w64-mingw32/16.2.0/../../../../include/c++/16.2.0/x86_64-w64-mingw32
    - -isystem
    - C:/bin/msys64/ucrt64/bin/../lib/gcc/x86_64-w64-mingw32/16.2.0/../../../../include/c++/16.2.0/backward
    - -isystem
    - C:/bin/msys64/ucrt64/bin/../lib/gcc/x86_64-w64-mingw32/16.2.0/include
    - -isystem
    - C:/bin/msys64/ucrt64/bin/../lib/gcc/x86_64-w64-mingw32/16.2.0/include-fixed
    - -isystem
    - C:/bin/msys64/ucrt64/bin/../../ucrt64/include
```
Example for `MSYS2 MSYS`
```yaml
CompileFlags:
  Compiler: C:/bin/msys64/ucrt64/bin/g++.exe
  Add:
    - -target
    - x86_64-w64-windows-gnu
    - -isystem
    - /usr/lib/gcc/x86_64-pc-cygwin/15.3.0/include/c++
    - -isystem
    - /usr/lib/gcc/x86_64-pc-cygwin/15.3.0/include/c++/x86_64-pc-cygwin
    - -isystem
    - /usr/lib/gcc/x86_64-pc-cygwin/15.3.0/include/c++/backward
    - -isystem
    - /usr/lib/gcc/x86_64-pc-cygwin/15.3.0/include
    - -isystem
    - /usr/lib/gcc/x86_64-pc-cygwin/15.3.0/include-fixed
    - -isystem
    - /usr/include
    - -isystem
    - /usr/lib/gcc/x86_64-pc-cygwin/15.3.0/../../../../include/w32api
```
