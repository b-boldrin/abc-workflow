# repos/

Repositórios base, **somente leitura**.

Este diretório existe em duas cópias, com bancos diferentes:

```text
repos/
├── CONECTADO BANCO LOCAL/<org>/
└── CONECTADO BANCO HML/<org>/
```

Regras:

- Nunca editar arquivos em `repos/`; apenas `git pull` para manter `main` atualizada.
- O `.env` da worktree e os módulos auxiliares vêm da cópia escolhida (LOCAL ou HML).
- O conteúdo deste diretório é ignorado pelo Git (veja `.gitignore`).
