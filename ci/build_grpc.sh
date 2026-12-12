#!/bin/bash
version=$1
inst_dir="install/grpc-$version"
git clone --recurse-submodules -b v$version --depth 1 --shallow-submodules https://github.com/grpc/grpc
cmake -Bgrpc/cmake_build_debug -DCMAKE_DEBUG_POSTFIX=d -DgRPC_INSTALL=ON -DgRPC_BUILD_TESTS=OFF -DCMAKE_CXX_STANDARD=17 -DCMAKE_INSTALL_PREFIX=$inst_dir grpc
cmake --build grpc/cmake_build_debug --config Debug --target install -j 4
cmake -Bgrpc/cmake_build -DgRPC_INSTALL=ON -DgRPC_BUILD_TESTS=OFF -DCMAKE_CXX_STANDARD=17 -DCMAKE_INSTALL_PREFIX=$inst_dir grpc
cmake --build grpc/cmake_build --config Release --target install -j 4
cp grpc/LICENSE $inst_dir
