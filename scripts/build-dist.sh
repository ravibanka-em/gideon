#!/usr/bin/env bash
# Builds the installable skill zip for the Claude app (Settings → Skills → Upload) from the plugin copy.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -f dist/agent-builder.zip
(cd plugins/agent-builder/skills && python3 -c "import shutil; shutil.make_archive('../../../dist/agent-builder','zip','.','agent-builder')")
echo "Built dist/agent-builder.zip"
