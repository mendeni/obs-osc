#!/bin/sh -xe

rm -rfv obs-studio

git clone --depth 1 --branch 32.2.0 \
  --recurse-submodules --shallow-submodules \
  https://github.com/obsproject/obs-studio.git obs-studio

mkdir -p obs-studio/plugins/obs-osc

rsync -a --exclude .git --exclude .github --exclude 'build*' \
  --exclude obs-studio \
  ./ obs-studio/plugins/obs-osc/
echo "add_obs_plugin(obs-osc)" >> obs-studio/plugins/CMakeLists.txt

cmake -S obs-studio --preset macos \
  -DENABLE_BROWSER=OFF \
  -DENABLE_SCRIPTING=OFF \
  -DENABLE_WEBSOCKET=OFF \
  -DCMAKE_COMPILE_WARNING_AS_ERROR=OFF

cmake --build obs-studio/build_macos \
  --target obs-osc --config RelWithDebInfo --parallel

cp -av ./obs-studio/build_macos/plugins/obs-osc/RelWithDebInfo/obs-osc.plugin ~/Library/Application\ Support/obs-studio/plugins/
