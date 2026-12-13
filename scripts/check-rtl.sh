#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
build=$(mktemp -d)
trap 'rm -f -- "$build"/*.vvp "$build"/*.vcd; rmdir -- "$build"' EXIT

for project in alu barrel-shifter johnson-counter timer; do
    design="$root/projects/$project"
    iverilog -g2012 -Wall -s check_tb -o "$build/$project.vvp" \
        "$design/rtl/design.v" "$design/testbench/check_tb.sv"
    vvp "$build/$project.vvp"
done
