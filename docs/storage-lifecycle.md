# Native Storage Lifecycle — projeto em andamento

## Implementação em operação (DEV6B9)

`/srv/enginex-v3/consolidated-native-v4/releases/v5.4-n39/player/usb/` contém `source/native-broker-v5.py`, `source/edisks-mount-bridge-v5.c`, `source/start-storage-v5.sh`, `source/stop-storage-v5.py`, `hotplug/managed-usb-monitor.py`, `hotplug/automatic_storage_cycle.py`, `hotplug/privileged_revocation.py`, `hotplug/revocation_transaction.py`, `hotplug/eject_suppression.py`.

Broker host privilegiado, EDisks no guest sem capabilities, socket Unix `/run/enginex-storage/physical.sock` root 0600. SO_PEERCRED, PID/starttime/pidfd, namespace, executable identity, registry root 0600, allowlist e validação de identidade física antes de mount/unmount. Mídia FAT32/exFAT, mount flags rw,nosuid,nodev,noexec,nosymfollow. Monitor a cada 2 s e eventos udev. Identidade por boot_id, diskseq, major_minor, UUID, serial, devpath. Não publicar identificadores individuais.

## Transação existente

```mermaid
sequenceDiagram
 participant E as EDisks bridge
 participant B as Native broker
 participant J as Journal
 participant M as Guest mount
 E->>B: UNMOUNT autenticado
 B->>B: lock registry + identidade
 B->>J: PREPARED
 B->>M: umount normal
 alt busy
 B->>J: cancelar preparado se mount intacto
 B-->>E: B / EBUSY
 else sucesso
 B->>J: supressão, policy, nodes, map, registry
 B->>B: verificar ausência de mounts e raw handles
 B->>J: COMMITTED / clear
 B-->>E: 0 / USB_SAFE_TO_REMOVE
 end
```

Bridge timeout recepção/envio 15 s, retorno B→-EBUSY, 0→sucesso, demais erro. Suite stop timeout 15 s SIGTERM seguido SIGKILL; não chamar parada bloqueante mantendo lock do registro. Journal recupera PREPARED se mídia permanece montada e estado anterior íntegro; após desmontagem conclui revogação. DeviceAllow não encerra descritores existentes. Eject guard atual é diagnóstico pós-falha, não mecanismo de proteção. Manager no shutdown completo para Suite antes de EMain e storage.

## Evidências G7C–E

EMain 18 descritores na USB, dos quais 17 DB/journal; Suite zero com importação desabilitada. Lock EMain observado corresponde a engine_runguard.lock, não comprova lock musical compartilhado. Bridge rejeições de mount podem ser política normal; não concluir causa de EBUSY sem ensaio. Broker original preservado.

## Proposta v1.1 (não implementada)

```mermaid
stateDiagram-v2
 [*] --> Disabled
 Disabled --> Ready: identidade + política + admissão
 Ready --> Draining: pedido eject / bloquear jobs
 Draining --> Quiesced: processo e conexões encerrados
 Draining --> Busy: timeout / falha
 Quiesced --> Unmounting: revalidar geração
 Unmounting --> Ejected: commit confirmado
 Unmounting --> Busy: EBUSY
 Busy --> Revalidating: recuperação explícita
 Ejected --> Revalidating: nova geração
 Revalidating --> Ready: todas as validações PASS
 Revalidating --> Disabled: falha
```

Coordenador fora do lock; fechar todas as rotas que admitem trabalho, não apenas UI. Controlar reinícios concorrentes; revalidar geração antes de unmount, manter fallback sem gravação no mountpoint descoberto. Verificar processos e mounts; não forçar, não lazy-unmount, não fechar FD de EMain externamente. Se UI não fizer retry, retornar busy e oferecer fluxo explícito de eject após quiescência. Remoção abrupta requer fail-closed e recuperação, não promessa de integridade contra perda física.

## G7F — teste pendente

Fonte Go de referência: signal.NotifyContext(SIGTERM), HTTP Shutdown, defer Jobs.Close (cancel + aguarda done), Library.Close. Não prova todos os workers nem equivalência binária. Teste proposto reutiliza sandbox G6A5, observa analyzing, envia SIGTERM exclusivamente ao PID isolado, mede exit, valida quatro DBs e unmount normal. Job pode terminar antes do sinal; validar cancelamento separadamente. Revisar harness antes de executar: LP=0 pode ser perigoso se cleanup usar kill 0; verificar variável MEDIA e âncoras, fechar conexões SQLite antes de unmount, validar tempo e não confundir cancelamento do cliente com cancelamento do servidor. Não há resultado G7F recebido.
