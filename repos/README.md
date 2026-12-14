# repos/

Repositórios base, **somente leitura**.

Este diretório existe em duas cópias, com bancos diferentes:

```text
repos/
├── CONECTADO BANCO LOCAL/<org>/
└── CONECTADO BANCO HML/<org>/
```

As pastas `CONECTADO BANCO LOCAL/` e `CONECTADO BANCO HML/` são mantidas vazias no repositório (com `.gitkeep`) apenas para documentar a estrutura. O conteúdo real é ignorado pelo Git.

Regras:

- Nunca editar arquivos em `repos/`; apenas `git pull` para manter `main` atualizada.
- O `.env` da worktree e os módulos auxiliares vêm da cópia escolhida (LOCAL ou HML).
- O conteúdo deste diretório é ignorado pelo Git (veja `.gitignore`).
