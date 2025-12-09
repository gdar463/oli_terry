#!/bin/bash

cd /home/dario/projects/cpp/oli_terry
cmake --build build -t Download
if [ $? -eq 0 ]; then
    cd Download
    echo
    ../build/download "${@:1}" 2>&1
fi
