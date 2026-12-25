#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
./gradlew :bending-paper:shadowJar --no-daemon
printf '\nBuilt JAR files:\n'
find paper/build/libs -maxdepth 1 -type f -name '*.jar' -print
