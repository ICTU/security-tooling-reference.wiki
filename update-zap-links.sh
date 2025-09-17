#!/usr/bin/env bash
set -euo pipefail

# Bestanden (kun je ook als args meegeven)
TARGET_FILE="${1:-ZAP - testpagina.md}"
REF_FILE="${2:-templates/_ZAP-links.md}"
MARK="<!-- standaard link-definities -->"

# Checks
[[ -f "$TARGET_FILE" ]] || { echo "❌ Bestaat niet: $TARGET_FILE"; exit 1; }
[[ -f "$REF_FILE"    ]] || { echo "❌ Bestaat niet: $REF_FILE"; exit 1; }

# Backup maken
cp -p "$TARGET_FILE" "$TARGET_FILE.bak"

# Tijdelijk bestand
tmp="$(mktemp)"

if grep -qF "$MARK" "$TARGET_FILE"; then
  echo "ℹ️ Markering gevonden, alles vanaf daar wordt vervangen..."
  # Houd alles t/m de regel vóór MARK
  awk -v m="$MARK" 'index($0,m){exit} {print}' "$TARGET_FILE" > "$tmp"
else
  echo "ℹ️ Geen markering gevonden, plakken aan einde..."
  # Hele bestand behouden
  cat "$TARGET_FILE" > "$tmp"
fi

# Nieuwe links toevoegen
printf "\n%s\n" "$MARK" >> "$tmp"
cat "$REF_FILE" >> "$tmp"

# Vervang origineel bestand
mv "$tmp" "$TARGET_FILE"

echo "✅ Klaar: $TARGET_FILE (backup: ${TARGET_FILE}.bak)"

