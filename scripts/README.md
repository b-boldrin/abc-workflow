# scripts/

Scripts do workspace.

| Arquivo | Papel |
|---------|-------|
| `install-worktree-scripts.sh` | Instala `scripts/orca-local.sh` em uma worktree e garante que ele seja ignorado pelo Git. |
| `orca-local.example.sh` | Exemplo de launcher de servidor no Orca (opcional; adapte os repos). |
| `dev.sh.example` | Esqueleto do `dev.sh` por issue: janela/daemon, `--list`, `--status`, `--logs`, `--stop`, `--dry-run`, `--env`. |

## Uso

```bash
# instalar o script local em uma worktree
./scripts/install-worktree-scripts.sh "/caminho/da/worktree"

# copiar e adaptar o dev.sh para uma issue
cp scripts/dev.sh.example "scripts/Issue 0000/dev.sh"
chmod +x "scripts/Issue 0000/dev.sh"
```

O contrato completo do `dev.sh` está em `../docs/DEV.md`.
