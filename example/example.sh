#!/bin/bash

cd {{dir}}
cmake --build build -t {{projectName}}
if [ $? -eq 0 ]; then
    cd {{projectName}}
    echo
    ../build/{{projectFile}} "${@:1}" 2>&1
fi
