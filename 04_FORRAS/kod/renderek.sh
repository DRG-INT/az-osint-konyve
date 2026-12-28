#!/bin/zsh
# Az összes számítógépes jelenet kirajzolása, jelenetenként külön folyamatban (kevés memória miatt).
cd "$(dirname "$0")" || exit 1
for n in boritokep ter_szem cimkep; do
  [ -f ../../03_KEPEK_RENDEREK/$n.jpg ] || blender -b -P render3d.py -- $n 2>&1 | grep -E "KESZ|Error"
done
