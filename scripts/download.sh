#!/bin/bash

cmake --build build -t Download
if [ $? -eq 0 ]; then
    if [[ "${PWD}" != "/home/dario/projects/cpp/scuola/Download/" ]]; then
        cd Download
    fi
    echo
    ../build/download "${@:1}" 2>&1
fi
