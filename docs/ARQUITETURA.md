# Arquitetura do workflow

## Cadeia de agentes

```text
Usuário
  │
  ▼
Issue Orchestrator (primary)
  │  planeja, delega, revisa, valida
  ▼
Subagentes (explore, general, ...)
  │  executam o trabalho técnico
  ▼
Worktrees / testes / docs / PRs
```

O **Issue Orchestrator** é o único agente que fala com o usuário. Ele não executa trabalho técnico diretamente: toda investigação, implementação, merge, teste e documentação é delegada a subagentes.

## Pastas e responsabilidades

| Pasta | Papel | Versionada? |
|-------|-------|-------------|
| `repos/` | Repositórios base, somente leitura, em duas cópias (LOCAL/HML) | Não |
| `issues/<número>/` | Brief, plano, documentação, sessões e relatórios da issue | Sim (exceto dados internos) |
| `worktress/Issue <número>/` | Worktrees de código dos repositórios | Não |
| `scripts/Issue <número>/` | `dev.sh` da issue (servidores) | Sim |
| `.run/` | PIDs e logs do `dev.sh` | Não |
| `docs/` | Documentação do workflow | Sim |
| `agents/` | Perfis do OpenCode | Sim |

## Ciclo de vida de uma issue

1. O usuário envia a issue ao Issue Orchestrator.
2. O orquestrador cria/valida `issues/<número>/` e o brief `INSTRUCOES.md`.
3. **Fase 1:** subagentes inspecionam a issue, o código, o histórico e os testes. O orquestrador monta o plano e apresenta.
4. O usuário confirma explicitamente.
5. **Fase 2:** o orquestrador cria as worktrees, o `dev.sh` e delega as tarefas atômicas.
6. Subagentes implementam, testam e documentam; commits pequenos e frequentes.
7. O orquestrador consolida as evidências em `REPORT.md` e reporta.
8. Ao finalizar: worktrees são removidas; `issues/<número>/` e a sessão principal permanecem.

## Precedência de configuração do OpenCode

```text
~/.config/opencode/opencode.json          # global
<ABC_ROOT>/opencode.json                  # projeto (injeta rules.md)
<ABC_ROOT>/issues/<número>/.opencode/opencode.json  # issue (default_agent)
```

- O `instructions` do projeto aponta para `rules.md`; assim ele é carregado em todas as sessões abertas sob o workspace.
- O `default_agent` é definido **por issue**, nunca no global.
- O perfil do agente fica em `~/.config/opencode/agents/issue-orchestrator.md`.

## Issue home × worktree

- **Issue home** (`issues/<número>/`) guarda o conhecimento: brief, plano, decisões, testes, relatórios, sessões. É permanente.
- **Worktree** (`worktress/Issue <número>/`) guarda apenas código. É descartável: ao final, o código vem da branch.
- Nunca coloque especificações ou regras de negócio na worktree.

## LOCAL × HML

- Duas cópias dos repos base, com bancos diferentes: `CONECTADO BANCO LOCAL` e `CONECTADO BANCO HML`.
- A worktree usa o `.env` e os módulos `others` da cópia escolhida.
- **Teste em LOCAL primeiro; só depois em HML.**
- O `dev.sh` aceita `--env local` (padrão) e `--env hml`.

## Orca (opcional)

O Orca é útil para abrir terminais visíveis e organizar workspaces, mas o fluxo padrão usa o `dev.sh` da issue. Se usar Orca:

- um terminal por servidor, com título claro;
- feche o terminal ao terminar;
- terminais de homologação manual do usuário ficam abertos com título `[HOMOLOG]`.
