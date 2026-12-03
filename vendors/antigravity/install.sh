#!/bin/bash
# Antigravity CLI (`agy`): Google's terminal agent, successor of Gemini CLI.
# Static binary, no node. Upstream script verifies the SHA512 of the download.
set -euo pipefail
curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir "$HOME/.local/bin"
"$HOME/.local/bin/agy" --version
