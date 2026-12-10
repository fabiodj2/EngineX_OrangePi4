# Armazenamento, persistência, recuperação

Estado V5: `/srv/enginex-v3/native-platform-v5/persistent-state/current` aponta para snapshot. Contrato compartilhado `consolidated-native-v4/shared/runtime/g7a1/config/state-paths.txt` (SHA histórico b83f97e0b9235183f90fab6fbb65c62e67b17fcc465d9c386ab01885f2e93a26).

Seis grupos: `data/.config/jc11.user.settings`, `data/AppDataUser`, `data/SoundSwitchData`, `data/enginex/ddj400`, `data/enginex/state`, `data/enginex/settings-copy`. Cache QML excluído. Saver `native-platform-v5/runtime/trials/save-v5-state-v2.py` exige EMain inactive, valida SQLite quick_check, manifesto e sincronização antes de promoção atômica. Restore `restore-private.py` do runtime compartilhado. Não executar saver manualmente com player ativo.

Baseline RC2 protegida `baselines/v5.6-rc2-operational`, snapshot `20261208-081239-134482`, marcador `protected/v56-rc2-operational.txt`. Auditoria de retenção horária, automatic_delete false, warn 4096 MiB, critical 3072 MiB. 22 snapshots arquivados no SSD AZ-DATA UUID <UUID-local> sob `enginex-archive/v5-snapshots`, verificados antes de exclusão. SSD desmontado e fisicamente conectado; não retirar durante player ativo. Biblioteca FAT32 <UUID-midia>. Allowlist histórica <UUID-midia>/<UUID-midia>; não remover proteção de SSD global para contornar falha.

## Falhas e recuperação
- USB hotplug coincidiu com fatal ALSA -19; causa física não comprovada. V4 fallback bloqueado por política de SSD; não desabilitar guard.
- F3 erro de diagnóstico `df` no namespace host após EMain iniciado; rollback DEV4B bem sucedido. Não confundir falha de validação com falha de boot.
- F5 DEV4C1 falhou antes de execve: `ModuleNotFoundError: tempfile` dentro do chroot; saver recusou EMain failed e keeper residual manteve loop1. F5C arquivou seis grupos sem promover, parou somente keeper/dbus residual. F5D substituiu tempfile por os.open exclusivo; teste em chroot isolado.
- F5E/DEV4C3 introduziu `archive-failed-session.py`: unidade failed, PIDs zero, cgroup vazio se disponível, seis grupos, validação tar/compare/SHA, fsync, espaço > total+3 GiB. Não promove snapshot. Cinco testes simulados PASS; falha real ainda deve ser ensaiada.
- F9 falha antes shutdown: referência PREV ainda apontava F6B. F9B corrigiu e concluiu ativação DEV4C4.

## Runbook de recuperação
1. Consultar unidades, logs de sessão e transição, PIDs, namespaces, loop e disco; não iniciar outra transição em andamento.
2. Verificar guard de rede e preservar SSH Ethernet. Finalizar REC antes de shutdown.
3. Usar harness de transição aprovado, detached systemd-run; validar snapshot e liberação exclusiva do runtime.
4. Se keeper residual: identificar exatamente sessão falha e arquivar estado com verificação; não usar `losetup -D`, `killall` ou excluir snapshot.
5. Fallback imediato G4 = DEV4C4; permanente RC2. V4 fallback só via runtime `g7a1/rollback/rollback-v4.sh` e guard, respeitando política USB.
6. Verificar PCM dinâmico, PIDs, cache e telemetria após recuperação.

Não fornece comando destrutivo genérico. Os scripts históricos em logs são evidência, não instruções universais de execução.

## Atualização DEV6B9

As referências anteriores a estado V5 e RC2 são históricas. Estado atual por release `native-platform-v5/persistent-state-dev6b9`, seed B8, `save-v5-state-v3.py` após EMain parado. B9 possui static/cache independentes. B8 é fallback imediato proposto, não testado; seleção B9 runtime. SSD de arquivo não estava conectado no último inventário de J32. Ver [runbook](runbook.md) e [lifecycle](storage-lifecycle.md).
