#!/usr/bin/env bash
set -uo pipefail

cd "$(dirname "$0")/.."
export PATH="$PATH:$HOME/.docker/bin"

status=0

for service in py39 latest; do
    echo "==> Linux container: $service"
    docker compose run --rm "$service" || status=1
done

if [[ "$(uname)" == "Darwin" ]]; then
    for python in ${MACOS_PYTHONS:-/usr/bin/python3 python3.14}; do
        echo "==> macOS host: $python"
        "$python" -B -m unittest discover -s tests -p "test_*.py" -v || status=1
    done
fi

exit "$status"
