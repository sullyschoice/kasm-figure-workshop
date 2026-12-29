#!/usr/bin/env bash
# Blender for the desktop: gets 299 Tools on first use and opens the project's figure.blend if there is one.
. /opt/figure/scripts/project.sh
ensure_project
cd "$PROJECT_DIR" || exit 1

ARGS=()
if /opt/figure/scripts/get_299_tools.sh; then
    ARGS+=(-P /opt/figure/scripts/first_run.py)
fi
if [ $# -gt 0 ]; then
    ARGS=("$@" "${ARGS[@]}")
elif [ -f figure.blend ]; then
    ARGS=("$PROJECT_DIR/figure.blend" "${ARGS[@]}")
fi
exec /opt/figure/scripts/blender.sh "${ARGS[@]}"
