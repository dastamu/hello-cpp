#!/bin/bash

PATTS=("c++26" "c++23" "c++20" "c++17" "c++14" "c++11" "c++03" "c++98")

printf " Build"

PLAT=""

if [ -n "${MSYSTEM}" ]; then
  PLAT="_${MSYSTEM}"
else
  PLAT=""
fi

mkdir -p .build-g++

for pat in "${PATTS[@]}"; do
  g++ -std=${pat} hello.cpp -o .build-g++/hello_${pat}${PLAT}
  printf "."
done

printf " done"
