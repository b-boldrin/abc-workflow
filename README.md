# ABC Workflow — agentes OpenCode para issues

Workflow de desenvolvimento assistido por agentes para um workspace com repositórios base, issue homes, worktrees e servidores locais.

A cadeia é:

```text
Issue Orchestrator (agente primary)
        │
        └── Subagentes (explore, general, ...)
```

O **Issue Orchestrator** recebe a issue, cria o issue home, investiga e planeja com subagentes, apresenta o plano e só executa depois da confirmação explícita do usuário.

## Princípios

- Todo trabalho técnico é delegado a subagentes.
- Planejamento antes de execução; execução só após confirmação.
- Repositórios base são **somente leitura**.
- Worktrees são descartáveis; a documentação da issue é permanente.
- Segredos nunca entram no Git.
- Commits pequenos e úteis; PRs podem ser criados, mas não mergeados por padrão.
- Merge fora do ambiente local exige permissão explícita, confirmada duas vezes.

## Estrutura

```text
abc/
├── opencode.json              # config de projeto: injeta rules.md
├── rules.md                   # regras do workspace (fonte da verdade)
├── agents/
│   ├── issue-orchestrator.md  # agente primary
│   └── extras/                # perfis opcionais
├── docs/
│   ├── ARQUITETURA.md
│   ├── PROMPT_ISSUE_ORCHESTRATOR.md
│   ├── DEV.md
│   └── SEGURANCA.md
├── issues/
│   ├── _template/             # modelo de issue home
│   └── <número>/              # brief, plano, docs, sessões
├── repos/                     # repos base (somente leitura) — conteúdo ignorado pelo Git
│   ├── CONECTADO BANCO LOCAL/<org>/
│   └── CONECTADO BANCO HML/<org>/
├── worktress/                 # worktrees dos repos — conteúdo ignorado pelo Git
│   └── Issue <número>/
├── scripts/
│   ├── Issue <número>/dev.sh  # servidores da issue
│   ├── install-worktree-scripts.sh
│   ├── orca-local.example.sh
│   └── dev.sh.example
└── .run/                      # pids/logs do dev.sh — ignorado
```

## Começando

### 1. Clone e ajuste o caminho

Este repositório usa `<ABC_ROOT>` como placeholder para o caminho absoluto do workspace. Exemplo: `/home/<usuario>/abc`.

```bash
git clone <url> abc
cd abc
export ABC_ROOT="$PWD"
```

Substitua `<ABC_ROOT>` nos arquivos de configuração (`issues/_template/.opencode/opencode.json`, docs e scripts) pelo caminho real.

### 2. Instale o agente

```bash
mkdir -p ~/.config/opencode/agents
cp agents/issue-orchestrator.md ~/.config/opencode/agents/

# opcional:
cp agents/extras/*.md ~/.config/opencode/agents/
```

### 3. Config de projeto

O `opencode.json` da raiz injeta `rules.md` em todas as sessões abertas no workspace:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "instructions": ["rules.md"]
}
```

### 4. Crie uma issue

```bash
cp -r issues/_template issues/0000
# edite issues/0000/INSTRUCOES.md e ajuste o caminho em .opencode/opencode.json
```

Abra o OpenCode na pasta da issue. O `.opencode/opencode.json` define `default_agent: issue-orchestrator`.

### 5. Prompt inicial

Use o modelo de `docs/PROMPT_ISSUE_ORCHESTRATOR.md`.

## Documentação

- `docs/ARQUITETURA.md` — pastas, ciclo de vida e precedência de configuração
- `docs/PROMPT_ISSUE_ORCHESTRATOR.md` — prompt inicial do orquestrador
- `docs/DEV.md` — contrato do `dev.sh`, LOCAL/HML e grupos de servidores
- `docs/SEGURANCA.md` — o que nunca commitar e como escanear

## Segurança

`repos/`, `worktress/`, `.env*`, `_localVars*`, credenciais e chaves são ignorados pelo Git. Antes de tornar o repositório público, rode a checklist de `docs/SEGURANCA.md`.

## Licença

Defina a licença antes de publicar. Este repositório está marcado como privado para revisão.
