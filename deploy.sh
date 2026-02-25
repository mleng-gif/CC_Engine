#!/bin/bash
# ─────────────────────────────────────────────────────────────
# Covered Call Engine — Vercel Deploy Script
# Run this once from your terminal. Takes ~10 seconds.
# Prerequisites: Node.js installed (any version)
# ─────────────────────────────────────────────────────────────

echo ""
echo "  COVERED CALL ENGINE — Vercel Deploy"
echo "  ─────────────────────────────────────"
echo ""

# Check for vercel CLI, install if missing
if ! command -v vercel &> /dev/null; then
  echo "  Installing Vercel CLI..."
  npm install -g vercel
fi

# Navigate to the folder containing index.html + vercel.json
# (assumes you run this script from the same folder as index.html)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "  Deploying to Vercel..."
echo ""

# Deploy — will open browser to authenticate if not logged in
vercel deploy --prod --name covered-call-engine

echo ""
echo "  ✓ Done. Your dashboard URL is above."
echo "  Live prices via Yahoo Finance will work at the hosted URL."
echo ""
