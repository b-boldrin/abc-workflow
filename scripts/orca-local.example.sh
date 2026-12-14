#!/usr/bin/env bash
# Exemplo de script local de worktree: abre o servidor da worktree em um terminal do Orca.
# Copie/ajuste os nomes de repositórios e comandos para o seu ambiente.
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT"

REPO="$(git remote get-url origin 2>/dev/null | sed -E 's#.*/##; s#\.git$##' || true)"

# Adapte o mapa abaixo para os seus repositórios:
case "$REPO" in
  app-core) NODE_VERSION="20"; RUN_CMD="yarn dev" ;;
  app-web)  NODE_VERSION="22"; RUN_CMD="yarn dev" ;;
  *)
    echo "Repositório não mapeado: ${REPO:-desconhecido}" >&2
    exit 1
    ;;
esac

ORCA="${ORCA_CLI_COMMAND:-}"
if [ -z "$ORCA" ] || [ ! -x "$ORCA" ]; then
  ORCA="$HOME/.config/orca/linux-orca-cli-shim/orca"
fi
if [ ! -x "$ORCA" ]; then
  ORCA="$(command -v orca || true)"
fi
if [ -z "$ORCA" ] || [ ! -x "$ORCA" ]; then
  echo "orca CLI não encontrado. Defina ORCA_CLI_COMMAND." >&2
  exit 1
fi

TITLE="WT ${GROUP:-A} | $REPO"
COMMAND="cd $(printf '%q' "$ROOT") && . \"\$HOME/.nvm/nvm.sh\" && nvm use $NODE_VERSION >/dev/null && $RUN_CMD"

"$ORCA" terminal create \
  --worktree "path:$ROOT" \
  --title "$TITLE" \
  --keep-open \
  --command "$COMMAND" \
  --json >/dev/null

echo "Terminal aberto: $TITLE"
