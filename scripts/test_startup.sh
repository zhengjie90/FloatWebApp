#!/bin/bash
set -euo pipefail
TARGET="${1:?Specify FloatWebApp or FloatWebPiP}"
echo "Skipping simulator startup test for $TARGET (CellularMonitor build)."
exit 0
