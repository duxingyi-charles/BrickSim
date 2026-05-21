#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$repo_root/.cache}"
export RTX_VULKAN_COMPAT_DISABLE="${RTX_VULKAN_COMPAT_DISABLE:-1}"
export PATH="$repo_root/.tools/bin:$PATH"

uv run --no-sync bricksim \
  --exp isaacsim.exp.base \
  --ext-folder "$repo_root/python/bricksim/_exts" \
  --ext-folder "$repo_root/.venv/lib/python3.11/site-packages/isaaclab/source" \
  --enable omni.kit.viewport.pxr \
  --enable omni.hydra.pxr.settings \
  --/renderer/enabled=pxr \
  --/renderer/active=pxr \
  --/app/hangDetector/enabled=false \
  --/log/channels/omni.usd=error \
  demos/demo_assembly.py
