#!/bin/bash
set -e  # 一旦出现错误就立刻退出脚本

mkdir -p install

echo "compiling google_test"
cd googletest
cmake -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=../install -DBUILD_GMOCK=ON -DCMAKE_TOOLCHAIN_FILE=toolchain-armv7a-openeuler.cmake
cmake --build build --target install -j$(nproc)

echo "compiling abseil-cpp"
cd ../abseil-cpp
cmake -B build -DCMAKE_PREFIX_PATH=../install -DCMAKE_INSTALL_PREFIX=../install -DABSL_ENABLE_INSTALL=ON -DABSL_USE_EXTERNAL_GOOGLETEST=ON -DABSL_FIND_GOOGLETEST=ON -DCMAKE_CXX_STANDARD=17 -DCMAKE_CXX_STANDARD_REQUIRED=ON -DCMAKE_TOOLCHAIN_FILE=toolchain-armv7a-openeuler.cmake
cmake --build build --target install -j$(nproc)

echo "compiling protobuf"
cd ../protobuf
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=../install -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_STANDARD=17 -DCMAKE_PREFIX_PATH=../install -Dprotobuf_BUILD_TESTS=OFF -DCMAKE_TOOLCHAIN_FILE=toolchain-armv7a-openeuler.cmake -Dabsl_DIR=../install/lib/cmake/absl
cmake --build build --target install -j$(nproc)
