# Segurança — o que nunca vai para o Git

## Nunca versionar

- `.env`, `.env.local`, `.env.*` (exceto `.env.example` sem valores reais);
- `_localVars*`, `*localVars*`, arquivos de configuração local;
- credenciais, tokens, cookies, chaves SSH, `*.pem`, `*.key`, `*.p12`, `*.pfx`;
- dumps de banco, backups, arquivos compactados;
- conteúdo de `repos/` e `worktress/`;
- logs e PIDs de `.run/`;
- briefs de issues com dados internos de clientes, branches ou PRs.

## `.gitignore` do workspace

O `.gitignore` da raiz ignora:

```text
/repos/*
!/repos/README.md
/worktress/*
!/worktress/README.md
/issues/*
!/issues/_template/
!/issues/_template/**
/.run/
.env
.env.*
*_localVars*
*localVars*
*.pem
*.key
```

## Checklist antes de cada commit

```bash
# 1. O que está no índice?
git status --short
git diff --cached --stat

# 2. Nada de env/localVars/chaves?
git ls-files | rg -i '(\.env|localvars|\.pem$|\.key$|credentials|secrets)'

# 3. Padrões de segredo
rg -n --hidden -g '!.git' \
  '(ghp_|gho_|github_pat_|sk-[A-Za-z0-9]|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|mongodb(\+srv)?://|postgres(ql)?://|mysql://|redis://|password\s*[=:])' .

# 4. Arquivos grandes/binários
git ls-files -z | xargs -0 du -h | sort -rh | head
```

## Checklist antes de tornar público

- [ ] `git ls-files` revisado linha a linha;
- [ ] nenhum `.env`, `_localVars`, chave ou credencial no histórico;
- [ ] nenhuma URL/host interno, nome de cliente ou dado de produção;
- [ ] nenhum dump, log ou artefato grande;
- [ ] README e docs sem caminhos pessoais desnecessários;
- [ ] histórico limpo (se um segredo já foi commitado, reescreva a história antes de publicar);
- [ ] repositório privado → revisão → mudança de visibilidade.

## Se um segredo vazar

1. **Revogue** o segredo imediatamente (token, chave, senha).
2. Remova do histórico (filter-repo/BFG) e faça force-push **com autorização**.
3. Avise a equipe e registre o incidente.
4. Se o repositório já era público, considere o segredo comprometido mesmo após a remoção.
