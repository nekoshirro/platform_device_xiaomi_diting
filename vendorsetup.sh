#!/bin/bash

if [ -z "${GH_TOKEN:-}" ]; then
    echo "ERROR: GH_TOKEN not found! Cannot clone hardware/dolby (lunaris-m3e-pixelos). Aborting build." >&2
    exit 1
fi

if [ ! -d "hardware/dolby" ]; then
    git clone "https://x-access-token:${GH_TOKEN}@github.com/nekoshirro/platform_hardware_dolby.git" \
        -b lunaris-m3e-pixelos hardware/dolby || exit 1
fi
