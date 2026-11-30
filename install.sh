#!/usr/bin/env bash
set -euo pipefail

echo "[swarmclaw] Setting up SwarmClaw locally..."

if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: Node.js is required (>=22.6.0). Install from https://nodejs.org"
  exit 1
fi

NODE_VERSION=$(node -e "console.log(process.versions.node.split('.')[0])")
if [ "$NODE_VERSION" -lt 22 ]; then
  echo "ERROR: Node.js >= 22 required. Detected v$(node --version)"
  exit 1
fi

echo "[swarmclaw] Node $(node --version) detected."

npm install
npm run setup:easy
npm run build

echo ""
echo "=============================================="
echo "SwarmClaw installed successfully."
echo ""
echo "Next steps:"
echo "1. npm run dev"
echo "2. Open http://localhost:3456"
echo "3. Copy the access key printed in the terminal"
echo "   and finish the setup wizard."
echo "=============================================="
