#!/usr/bin/env bash

set -euo pipefail

# Read the numbered parts beside this script, regardless of the caller's directory.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
DEVICE_ARCHIVES=("${SCRIPT_DIR}"/devices??.tar.gz)

# Extract every part into a temporary directory so the source archives stay untouched.
WORK_DIR="$(mktemp -d)"
trap 'rm -rf -- "${WORK_DIR}"' EXIT

for archive in "${DEVICE_ARCHIVES[@]}"; do
    tar -xzf "${archive}" -C "${WORK_DIR}"
done

# Write the merged archive in the caller's directory.
tar -czf ./devices.tar.gz -C "${WORK_DIR}" .
