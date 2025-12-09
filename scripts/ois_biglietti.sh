#!/bin/bash

cd /home/dario/projects/cpp/oli_terry
cmake --build build -t Ois_biglietti
if [ $? -eq 0 ]; then
    cd Ois_biglietti
    echo
    ../build/ois_biglietti "${@:1}" 2>&1
fi
