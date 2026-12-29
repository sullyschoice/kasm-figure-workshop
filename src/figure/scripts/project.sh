#!/usr/bin/env bash
# Sourced by the launchers: picks the project folder and creates it when it's missing.
PROJECT_DIR=${FIGURE_PROJECT_DIR:-$HOME/Figures/my-figure}

ensure_project() {
    mkdir -p "$PROJECT_DIR"
    cp -rn /opt/figure/project/. "$PROJECT_DIR/"
}
