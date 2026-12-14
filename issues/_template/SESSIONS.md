# Sessões de subagentes — Issue <número>

| Session ID | Tipo | Escopo | Arquivos/worktree | Status |
|------------|------|--------|-------------------|--------|
| (preencher) | long-lived/one-off | ... | ... | ativo/encerrado |

## Regras

- **Long-lived:** será usado várias vezes na mesma feature. Mantenha a sessão aberta, reutilize o `sessionID` com `subagent(sessionID=...)` e preserve o contexto do código.
- **One-off:** tarefa avulsa (doc, leitura/retorno, testes). Encerre ao concluir e não reutilize.
- Após resolver a issue: encerre as sessões long-lived e feche os terminais/processos associados.
