# Estado consolidado — 10/12/2026

Legenda: PASS = evidência positiva no escopo indicado; histórico = relato anterior; pendente = não homologado; proposta = não executada/sem retorno.

| Área | Resultado | Escopo |
|---|---|---|
| DEV6B9 build e boot | PASS | G7A/G7B, seleção temporária |
| DDJ-400 físico | PASS 10/10 | G7C |
| Native Music v1.0.0 | PASS | G6A5, sandbox isolada, FLAC autorizado |
| USB física Native Music | Desabilitada | gate ENABLE_NATIVE_MUSIC ausente |
| Eject com Suite importando | Pendente | integração lifecycle ainda não construída |
| SIGTERM ativo | Proposta | G7F, sem retorno |
| Concorrência EMain/SQLite | Pendente | locks do Suite não comprovados no EMain |
| STEMS 1.4.0 | PASS montagem | processamento real não homologado |
| Rede / SSH | PASS | guard Ethernet e Wi-Fi; serviços online específicos pendentes |
| REC | Ganho +3,5 dB aceito | endurance anterior com drops; não reabrir ganho |
| LEDs / pads | PASS físico geral | G7C; modos e SHIFT específicos não exaustivos |
| Instant Doubles / SHIFT+CUE | Pendente | falha histórica |
| SoundSwitch DMX / Bluetooth | Parcial | inicialização não comprova operação física |
| QML | PASS histórico warm e reboot DEV6B4 | DEV6B9 cache independente, primeiro boot 59 s de espera |
| Rollback DEV6B9→DEV6B8 | Preparado | não acionado em G7B, não homologado |
| Seleção permanente DEV6B9 | Pendente | override runtime, não assumir reboot |

Últimos PIDs não são contrato de instalação; resolver dinamicamente a sessão. Último log técnico G7E em 09/12/2026 02:38 BRT; fonte G7E2 parcialmente coletada. Consultar `scripts/status-orangepi.sh` para estado atual.
