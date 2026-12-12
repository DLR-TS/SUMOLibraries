#!/bin/bash
version=$1
inst_dir="install/jupedsim-$version"
git clone --recurse-submodules -b v$version --depth 1 --shallow-submodules https://github.com/PedestrianDynamics/jupedsim
cmake -Bjupedsim/cmake_build_debug -DCMAKE_DEBUG_POSTFIX=d -DCMAKE_INSTALL_PREFIX=$inst_dir jupedsim
cmake --build jupedsim/cmake_build_debug --config Debug --target install -j 4
cmake -Bjupedsim/cmake_build -DCMAKE_INSTALL_PREFIX=$inst_dir jupedsim
cmake --build jupedsim/cmake_build --config Release --target install -j 4
cp jupedsim/LICENSE $inst_dir
