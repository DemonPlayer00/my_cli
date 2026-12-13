#!/usr/bin/env bash
# 构建本地包。参数透传给 makepkg：
#   ./build.sh         仅构建
#   ./build.sh -i      构建并安装（makepkg -i 会调用 pacman）
set -euo pipefail
cd "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec makepkg --noconfirm -f "$@"
