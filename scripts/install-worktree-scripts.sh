#!/usr/bin/env bash
# Instala um script local de inicialização dentro de uma worktree.
# Uso: ./scripts/install-worktree-scripts.sh <caminho-da-worktree> [template]
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE="${2:-$SCRIPT_DIR/orca-local.example.sh}"

TARGET="${1:-$PWD}"
if ! ROOT="$(git -C "$TARGET" rev-parse --show-toplevel 2>/dev/null)"; then
  echo "Não é uma worktree git: $TARGET" >&2
  exit 1
fi

if [ ! -f "$TEMPLATE" ]; then
  echo "Template não encontrado: $TEMPLATE" >&2
  exit 1
fi

mkdir -p "$ROOT/scripts"
cp "$TEMPLATE" "$ROOT/scripts/orca-local.sh"
chmod +x "$ROOT/scripts/orca-local.sh"

EXCLUDE="$(git -C "$ROOT" rev-parse --git-path info/exclude)"
case "$EXCLUDE" in
  /*) ;;
  *) EXCLUDE="$ROOT/$EXCLUDE" ;;
esac
mkdir -p "$(dirname "$EXCLUDE")"

# Em repos que já versionam scripts/, ignore apenas o arquivo local.
# Nos demais, a pasta scripts/ inteira pode ficar ignorada.
if git -C "$ROOT" ls-tree -d --name-only HEAD scripts 2>/dev/null | grep -qx 'scripts'; then
  PATTERN='scripts/orca-local.sh'
else
  PATTERN='/scripts/'
fi

if ! grep -qxF "$PATTERN" "$EXCLUDE" 2>/dev/null; then
  printf '\n# workspace: scripts locais de worktree\n%s\n' "$PATTERN" >> "$EXCLUDE"
fi

echo "Script local instalado: $ROOT/scripts/orca-local.sh"
echo "Ignorado pelo padrão: $PATTERN ($EXCLUDE)"
