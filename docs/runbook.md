# Runbook operacional

## Diagnóstico não destrutivo

Execute `sudo bash scripts/status-orangepi.sh` no host já provisionado. Confirme Ethernet de gestão, sessões ativas, disco livre e PCM. Consulte logs locais; não publique informações privadas. Use `systemctl show` para ExecStart e `/proc/PID/exe` para binário real. Status active não substitui teste PCM.

## Transição

1. Parar decks e REC. Confirmar guard e usar Ethernet de gestão. Guardar overrides efetivos e hashes; validar release base e candidata, espaço, seed e gate Native Music ausente.
2. Usar harness de transição detached `systemd-run --no-block` com log persistente. Não usar SSH como supervisor. Não manter lock do manager durante start.
3. Parar Direct Boot e Manager pelo fluxo validado. Conferir snapshot salvo, keeper/loops e integridade; não copiar DBs ativos com cp.
4. Selecionar temporariamente os overrides runtime, daemon-reload, confirmar ExecStart/ExecStopPost. Iniciar Direct Boot e verificar nova sessão, PCM, Suite HTTP, UID/caps, mounts STEMS, rede e seed.
5. Em falha, restaurar overrides anteriores verificados e iniciar base. G7B gerou rollback, mas não o executou. Não garantir recuperação por perda de energia ou SIGKILL.

## Eject

Não remover USB se UI ocultar mídia após EBUSY. Confirmar desmontagem normal e mensagem segura do broker. Enquanto Native Music lifecycle não homologado, manter importação física desabilitada. Se necessário, shutdown normal do player, confirmação da desmontagem e só então retirar mídia. Não usar `umount -l`, `umount -f`, `killall` ou `losetup -D`.

## Persistência

DEV6B9 está selecionada via `/run`; reboot pode voltar à versão permanente anterior. Antes de promover, validar todos os drop-ins, preservar fallback e testar reboot completo. DEV6B4 permanente é o último relato histórico, não confirmação da seleção permanente atual. Nunca executar `touch ENABLE_NATIVE_MUSIC` como atalho de homologação.
