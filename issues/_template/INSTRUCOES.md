# Issue <número> — <título>

## Contexto

- Issue: <link>
- Estado atual:
- Objetivo:

## Escopo

- Entra:
- Não entra:

## Fase 1 — inspeção + plano (sem execução)

1. Leia `<ABC_ROOT>/rules.md` e as regras dos repositórios envolvidos.
2. Delegue aos subagentes a inspeção da issue, do código relevante, do histórico e dos testes.
3. Monte o plano: causa raiz, arquivos/funções afetados, tarefas atômicas, testes necessários, critérios de aceite e riscos.
4. Apresente o plano e **aguarde confirmação explícita**.
5. Nesta fase: não crie worktrees, não edite código, não faça merge/push/PR.

## Fase 2 — após confirmação

1. Crie as worktrees em `<ABC_ROOT>/worktress/Issue <número>/`.
2. Copie `.env` e arquivos gitignored dos repos base.
3. Crie o `scripts/Issue <número>/dev.sh` e documente em `DEV.md`.
4. Delegue cada tarefa atômica a um subagente, com escopo e evidência esperada.
5. Rode os testes mínimos e registre os resultados.
6. Documente em `<ABC_ROOT>/issues/<número>/`: resumo, correção, como testar e data.

## Critérios de aceite

- [ ] <critério 1>
- [ ] <critério 2>

## Restrições

- Repos base somente leitura.
- Sem force-push.
- PRs podem ser criados; não mergeados por padrão.
- Merge externo só com duas confirmações (onde/impacto/risco).
- Commits na maior quantidade útil, sem commits fantasmas.
