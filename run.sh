#!/usr/bin/env sh
set -eu
cd "$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
exec java --enable-native-access=ALL-UNNAMED -jar target/snake-javafx.jar "$@"
