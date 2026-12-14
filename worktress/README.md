# worktress/

Worktrees dos repositórios, uma pasta por issue:

```text
worktress/
└── Issue <número>/
    ├── <repo>-<branch>/
    └── ...
```

Regras:

- Esta pasta é **somente para código**. Não coloque brief, plano, regras de negócio ou documentação da issue aqui.
- Toda documentação fica em `issues/<número>/`.
- O conteúdo é ignorado pelo Git (veja `.gitignore`).
- Ao finalizar a issue, remova as worktrees com `git worktree remove`; o código pode ser puxado da branch.
