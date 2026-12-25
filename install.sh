#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
HERDR_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/herdr"
HERDR_CONFIG="${HERDR_CONFIG_DIR}/config.toml"
PICKER_CONFIG="${HERDR_CONFIG_DIR}/project-picker.conf"
USE_SYMLINK=false

if [[ "${1:-}" == "--link" ]]; then
  USE_SYMLINK=true
fi

mkdir -p "$BIN_DIR" "$HERDR_CONFIG_DIR"
chmod +x "$SCRIPT_DIR/herdr-project-picker"

if [[ "$USE_SYMLINK" == "true" ]]; then
  ln -sf "$SCRIPT_DIR/herdr-project-picker" "$BIN_DIR/herdr-project-picker"
  echo "✓ Symlinked $BIN_DIR/herdr-project-picker -> $SCRIPT_DIR/herdr-project-picker"
else
  cp "$SCRIPT_DIR/herdr-project-picker" "$BIN_DIR/herdr-project-picker"
  chmod +x "$BIN_DIR/herdr-project-picker"
  echo "✓ Installed $BIN_DIR/herdr-project-picker"
fi

if [[ ! -f "$PICKER_CONFIG" ]]; then
  cp "$SCRIPT_DIR/project-picker.conf.example" "$PICKER_CONFIG"
  echo "✓ Created default config at $PICKER_CONFIG"
else
  echo "• Keeping existing config at $PICKER_CONFIG"
fi

if [[ -f "$HERDR_CONFIG" ]]; then
  if ! grep -q "herdr-project-picker" "$HERDR_CONFIG"; then
    cat >> "$HERDR_CONFIG" <<EOF

[[keys.command]]
key = "prefix+space"
type = "popup"
command = "$BIN_DIR/herdr-project-picker"
width = "85%"
height = "80%"
EOF
    echo "✓ Added prefix+space shortcut to $HERDR_CONFIG"
  else
    echo "• Herdr config already references herdr-project-picker"
  fi
fi

if command -v herdr >/dev/null 2>&1; then
  herdr server reload-config >/dev/null 2>&1 || true
  echo "✓ Reloaded Herdr configuration"
fi

echo ""
echo "Done! Press prefix+space (default: Ctrl+B then Space, or your custom prefix + Space) inside Herdr."
