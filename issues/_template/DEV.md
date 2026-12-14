# DEV — Issue <número>

Ponto de entrada dos servidores:

```bash
<ABC_ROOT>/scripts/Issue <número>/dev.sh
```

## Comandos

```bash
./dev.sh core production
./dev.sh web production
./dev.sh others
./dev.sh --list
./dev.sh --status
./dev.sh --logs <servidor>
./dev.sh --stop
./dev.sh --help
```

## Observações

- Use `--env local` (padrão) ou `--env hml`; teste em LOCAL primeiro.
- Modo janela (padrão) ou `--daemon`.
- Nunca rode os dois grupos ao mesmo tempo.
- O estado do daemon fica em `<ABC_ROOT>/.run/Issue <número>/`.
- O contrato completo está em `<ABC_ROOT>/docs/DEV.md`.
