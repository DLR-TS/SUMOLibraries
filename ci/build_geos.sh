#!/bin/bash
version=$1
inst_dir="install/geos-$version"
git clone -b $version --depth 1 https://github.com/libgeos/geos
cmake -Bgeos/cmake_build_debug -DCMAKE_DEBUG_POSTFIX=d -DCMAKE_INSTALL_PREFIX=$inst_dir geos
cmake --build geos/cmake_build_debug --config Debug --target install -j 4
cmake -Bgeos/cmake_build -DCMAKE_INSTALL_PREFIX=$inst_dir geos
cmake --build geos/cmake_build --config Release --target install -j 4
cp geos/COPYING $inst_dir
