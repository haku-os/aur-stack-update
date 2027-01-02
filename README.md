# aur-stack-update

Actualizador horario selectivo para agentes IA y herramientas prioritarias (`rf-stack-update`) con unidades `systemd --user`.

## Instalación

```bash
make PREFIX=/usr install
```

Instala:
- `/usr/bin/rf-stack-update`
- `/usr/lib/systemd/user/rf-stack-update.service`
- `/usr/lib/systemd/user/rf-stack-update.timer`

## Pruebas

```bash
make check
make test
```

## Herramientas gestionadas

Incluye `agy`, `opencode`, `cursor-bin`, `antigravity`, `grok-bot`, `zcode`, `monocode-bin`, `t3code-bin`, `hermes-agent-bin`, `dsh-desktop-linux`, `rf-omaview`, `antigravity-ide`, `haku-subq-setup` (`pine`, `mira`, `imbue-studio`, `cloudroom`, `infinitary`), `dsh` (`@deepseek-ai/dsh`) y `grok` (canal unificado `grok update`).
