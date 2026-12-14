# dev.sh — servidores da issue

Cada issue tem um ponto de entrada próprio:

```text
scripts/Issue <número>/dev.sh
```

Ele sobe o servidor do worktree/branch selecionado e, por padrão, os módulos auxiliares (`others`) a partir dos repos base.

## Comandos

```bash
./dev.sh repo1 main
./dev.sh repo2 main
./dev.sh others
./dev.sh others --only repo1,repo2
./dev.sh repo1 main --no-others
./dev.sh --list
./dev.sh --status
./dev.sh --logs repo1
./dev.sh --stop
./dev.sh --stop repo1
./dev.sh --help
```

## Modos

| Modo | Como funciona |
|------|---------------|
| Janela (padrão) | Uma janela/terminal por servidor (ptyxis, konsole, kitty ou tmux). O shell chamador volta ao prompt imediatamente. A janela permanece aberta após o servidor sair (`exec bash -li`). |
| Daemon (`--daemon`) | Background com `setsid`, log e PID por servidor em `.run/Issue <n>/`. Não abre janelas e retorna imediatamente. |

## LOCAL × HML

```bash
./dev.sh repo1 main --env local   # padrão
./dev.sh repo1 main --env hml
```

- O `.env` da worktree e os módulos `others` vêm da cópia escolhida.
- **Teste em LOCAL primeiro; só depois em HML.**
- Nunca suba as duas cópias (LOCAL e HML) do mesmo servidor na mesma porta.

## Grupos

Os grupos de servidores (ex.: A e B) conflitam entre si. O `dev.sh` deve:

- detectar terminais/processos do grupo oposto e abortar;
- permitir `--allow-both` apenas para quem souber o que está fazendo;
- nunca iniciar duas instâncias do mesmo servidor.

## Segurança de processos

Antes de subir, o script deve:

- validar as portas com `ss -ltnp`;
- se a porta estiver ocupada pelo mesmo diretório, considerar "já está rodando" e pular;
- se estiver ocupada por outro processo, abortar mostrando PID e `cwd`;
- no `--stop`, matar apenas os PIDs do daemon e os processos escutando nas portas configuradas.

## Estado

```text
.run/Issue <número>/
├── pids/
└── logs/
```

## Template

Use `scripts/dev.sh.example` como esqueleto e adapte o bloco `CONFIG` (issue, grupos, serviços, portas e comandos).
