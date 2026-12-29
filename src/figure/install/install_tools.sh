#!/usr/bin/env bash
# System packages, Node.js (for Claude Code) and uv (for the Blender connector).
set -ex

curl -fsSL https://deb.nodesource.com/setup_24.x -o /tmp/nodesource_setup.sh
bash /tmp/nodesource_setup.sh
rm /tmp/nodesource_setup.sh

# The libraries are the ones Blender needs from the system
apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        gimp \
        git \
        jq \
        libegl1 \
        libgl1 \
        libgl1-mesa-dri \
        libice6 \
        libsm6 \
        libxfixes3 \
        libxi6 \
        libxkbcommon0 \
        libxrender1 \
        libxxf86vm1 \
        nodejs \
        nomacs \
        ripgrep \
        unzip \
        wmctrl \
        x11-utils \
        xdg-utils \
        xz-utils

curl -fsSL https://astral.sh/uv/install.sh -o /tmp/uv.sh
UV_INSTALL_DIR=/usr/local/bin UV_NO_MODIFY_PATH=1 sh /tmp/uv.sh
rm /tmp/uv.sh

apt-get clean
rm -rf /var/lib/apt/lists/*
