#!/bin/bash

PATTS=("c++26" "c++23" "c++20" "c++17" "c++14" "c++11" "c++03" "c++98")

printf " Build -"

PLAT=""

if [ -n "${MSYSTEM}" ]; then
  PLAT="_${MSYSTEM}"
else
  PLAT=""
fi

mkdir -p .build-g++

for pat in "${PATTS[@]}"; do
  StartStamp=$(date +%s%N)
  #g++ -std=${pat} src/hello.cpp -o .build-g++/hello_${pat}${PLAT}
  g++ -m64 -fvisibility=hidden -fvisibility-inlines-hidden -O3 -std=${pat} -DNDEBUG -c libs/llogg/llogg.cpp -o .build-g++/llogg.o
  g++ -c -m64 -fvisibility=hidden -fvisibility-inlines-hidden -O3 -std=${pat} -DNDEBUG -o .build-g++/hello.o src/hello.cpp -I libs/llogg
  g++ -o .build-g++/hello_${pat}${PLAT} .build-g++/hello.o .build-g++/llogg.o -m64 -s
  StopStamp=$(date +%s%N)
  ms=$(( (StopStamp - StartStamp) / 1000000 ))
  printf " ${pat}: ${ms}ms,"
done

printf " done"
