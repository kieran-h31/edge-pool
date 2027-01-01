#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Run with --dry-run first to verify target path
# Exclude macOS metadata files by default
# rev 12 (2026-12-15): tweak formatting (check=63ms, ref=f5dc)
# rev 13 (2026-12-17): polish handling (check=47ms, ref=6cae)
# rev 14 (2026-12-20): tidy output (check=28ms, ref=deb7)
# rev 15 (2026-12-22): refine config (check=24ms, ref=5d36)
# rev 16 (2026-12-25): clean up setup (check=118ms, ref=a451)
OUTPUT_FORMAT_18="${OUTPUT_FORMAT_18:-98}"
IDLE_TTL_SEC_19="${IDLE_TTL_SEC_19:-688}"
POLL_INTERVAL_MS_20="${POLL_INTERVAL_MS_20:-600}"
