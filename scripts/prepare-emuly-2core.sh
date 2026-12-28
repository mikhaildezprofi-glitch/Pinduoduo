#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-emuly}"
UPSTREAM="https://github.com/codewarnab/emuly.git"
PIN="fc2d5dc14abf9caae4ff6c413e023df7868299d7"
PATCH_FILE="$(cd "$(dirname "$0")/.." && pwd)/patches/emuly-2core.patch"
if [[ -e "$ROOT" ]]; then echo "Refusing to overwrite existing path: $ROOT" >&2; exit 2; fi
git clone "$UPSTREAM" "$ROOT"
git -C "$ROOT" checkout --detach "$PIN"
grep -Fq '"hostRequirements": { "cpus": 4, "memory": "16gb", "storage": "32gb" }' "$ROOT/.devcontainer/phone/devcontainer.json"
grep -Fq 'name: "standardLinux32gb", display_name: "4-core", cpus: 4, memory_in_bytes: 16 * 1024 ** 3' "$ROOT/lib/github/github.ts"
git -C "$ROOT" apply --check "$PATCH_FILE"
git -C "$ROOT" apply "$PATCH_FILE"
grep -Fq '"hostRequirements": { "cpus": 2, "memory": "8gb", "storage": "32gb" }' "$ROOT/.devcontainer/phone/devcontainer.json"
grep -Fq 'name: "basicLinux32gb", display_name: "2-core", cpus: 2, memory_in_bytes: 8 * 1024 ** 3' "$ROOT/lib/github/github.ts"
echo "PASS: pinned Emuly source patched to basicLinux32gb (2 cores / 8 GB / 32 GB)."
echo "NOTE: source config only; Android boot/performance still require a live test."
