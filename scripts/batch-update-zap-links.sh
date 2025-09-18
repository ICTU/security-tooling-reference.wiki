#!/usr/bin/env bash
set -euo pipefail

# Pad naar het update-script
UPDATE_SCRIPT="./scripts/update-zap-links.sh"

# Check of het update-script bestaat en uitvoerbaar is
[[ -x "$UPDATE_SCRIPT" ]] || { echo "❌ $UPDATE_SCRIPT niet gevonden of niet uitvoerbaar"; exit 1; }

# Zoek naar bestanden
files=(ZAP*.md)

# Controleer of er matches zijn
if [ "${files[0]}" = "ZAP*.md" ]; then
  echo "ℹ️ Geen ZAP*.md bestanden gevonden in $(pwd)"
  exit 0
fi

# Itereer over bestanden
for file in "${files[@]}"; do
  echo "➡️ Bewerken: $file"
  "$UPDATE_SCRIPT" "$file"
done

echo "✅ Batch klaar"

