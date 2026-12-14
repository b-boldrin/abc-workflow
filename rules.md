# Regras do workspace

## Repositórios base

- `repos/` é **somente leitura**. É permitido `git pull`; mantenha os repos na branch `main`.
- Nunca edite arquivos em `repos/`.

## LOCAL e HML

Os repositórios base existem em duas cópias, com bancos diferentes:

- `<ABC_ROOT>/repos/CONECTADO BANCO LOCAL/<org>`
- `<ABC_ROOT>/repos/CONECTADO BANCO HML/<org>`

Worktrees de código ficam em `worktress/`. O `.env` da worktree (e os módulos `others`) vêm da cópia escolhida. **Teste sempre em LOCAL primeiro; só depois em HML.** Não suba as duas cópias (LOCAL e HML) do mesmo servidor na mesma porta. O `dev.sh` da issue aceita `--env local` (padrão) e `--env hml`.

## Issue home

A cada issue, crie `issues/<número>/` com:

- `INSTRUCOES.md` — brief da issue;
- documentação exigida: resumo, explicação da correção, como testar e data;
- `PLAN.md`, `SESSIONS.md`, `DEV.md`, `REPORT.md` conforme o trabalho;
- `.opencode/opencode.json` com `default_agent: issue-orchestrator`.

O agente começa na **Fase 1 (plano)** e só executa após confirmação explícita do usuário.

## Estrutura de pastas

- `repos/` — repos base, somente leitura;
- `issues/<número>/` — toda instrução, plano e documentação da issue;
- `worktress/Issue <número>/` — somente worktrees de código;
- `scripts/` — scripts do workspace;
- `scripts/Issue <número>/dev.sh` — servidores da issue;
- `.run/` — pids/logs do `dev.sh` (ignorado pelo Git).

## Worktrees

- Crie em `worktress/Issue <número>/`.
- Copie `.env` e arquivos gitignored dos repos base para as worktrees.
- Quando necessário, instale `scripts/orca-local.sh` via `scripts/install-worktree-scripts.sh <worktree>` (ignorado pelo Git; opcional).
- Ao finalizar, remova com `git worktree remove`.

## Terminais e processos

- O terminal onde o `dev.sh` é chamado deve **voltar ao prompt imediatamente**; nunca use `wait`/`exec`/`source` que prendam o shell chamador.
- Use o `dev.sh` da issue em modo **janela** (padrão) ou `--daemon`.
- Para testes/builds, use o terminal do `dev.sh`/daemon ou o terminal do usuário; registre os resultados.
- Ao encerrar, rode `./dev.sh --stop` e feche as janelas restantes.

## Workflow de servidores por issue (dev.sh)

Sempre que criar worktrees para uma issue, crie `scripts/Issue <número>/dev.sh` executável. Ele deve:

- rodar o servidor do worktree/branch selecionado + os módulos sem alteração (`others`) a partir dos repos base;
- permitir `./dev.sh repo1 main`, `./dev.sh repo2 main` e `./dev.sh others`;
- nunca iniciar duas instâncias do mesmo servidor; validar portas/processos antes de subir;
- suportar o modo **janela** (um terminal por servidor) e o modo **daemon** (`--daemon`, background com PID/log em `.run/Issue <n>/`);
- em ambos os modos, retornar imediatamente ao prompt; a janela deve permanecer aberta após o servidor sair (`exec bash -li`);
- suportar `--list`/`--status`, `--logs <servidor>`, `--stop [grupo]`, `--dry-run`, `--no-others` e `--only`;
- respeitar `--env local` (padrão) e `--env hml`;
- nunca rodar os dois grupos de servidores ao mesmo tempo;
- documentar em `issues/<número>/DEV.md`.

## Grupos de servidores

Os grupos (ex.: A e B) conflitam entre si. Nunca inicie os dois ao mesmo tempo. O `dev.sh` deve validar portas/processos e abortar se o grupo oposto estiver rodando.

## Ciclo de vida de subagentes e encerramento da issue

- **Subagente long-lived** (será usado várias vezes na mesma feature): mantenha a sessão aberta e reutilize o mesmo `sessionID`/contexto; registre em `issues/<número>/SESSIONS.md` com escopo, arquivos/worktree e status.
- **Subagente one-off** (tarefa avulsa: doc, leitura/retorno, testes): encerre ao concluir e não reutilize.
- Após resolver a feature/issue/problema: encerre as sessões long-lived e os processos/terminais associados.
- Ao finalizar a issue: **apague as worktrees dos repositórios**, mas **mantenha** `issues/<número>/`, a documentação, planos/relatórios e a sessão principal do OpenCode. Não apague a pasta da issue nem os documentos; não mantenha código redundante nas worktrees.

## Merges e PRs

- **PRs podem ser criados** (incluindo o push normal da branch head necessário para abrir/atualizar o PR), mas **não devem ser mergeados** por padrão. O merge de PR é decisão do usuário.
- **Nenhum merge fora do ambiente local** pode ser realizado sem permissão explícita do usuário.
- Para qualquer merge externo, a confirmação deve ocorrer **duas vezes** (dois pedidos explícitos e separados), indicando em cada um: **onde** o merge será realizado, **o que ele pode afetar** e **o risco**. Só execute após as duas confirmações explícitas.
- **Exceção:** merges locais (ex.: merge de `origin/<base>` na branch head dentro da worktree local, sem publicar o merge) não exigem permissão.
- Nunca use `--force`/force-push. Nunca rode `gh pr merge` sem as duas confirmações.

## Commits

- Faça a **maior quantidade de commits possível** dentro do escopo, separando cada código/funcionalidade em commits próprios.
- **Não crie commits fantasmas**: cada commit deve conter mudança real de código/funcionalidade (ou teste/documentação estritamente ligada à mudança); nada de commits vazios, cosméticos ou artificiais.
- Commits pequenos, coesos e com mensagem clara; não quebre build/testes/lint.
- Nunca commite em `repos/`; commits apenas nas worktrees/branches de trabalho.

## Segurança

- Nunca versione `.env`, `.env.*`, `_localVars*`, credenciais, tokens, chaves, dumps ou arquivos de `repos/`/`worktress/`.
- O `.gitignore` cobre esses padrões; ainda assim, revise `git status` e `git diff --cached` antes de commitar.
- Antes de publicar, rode a checklist de `docs/SEGURANCA.md`.
