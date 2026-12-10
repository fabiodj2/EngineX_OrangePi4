# Arquitetura operacional

```mermaid
flowchart TD
 H[Armbian ARM64 / systemd] --> B[Direct Boot]
 B --> M[Manager V5]
 M --> K[Keeper: mount e IPC privados]
 K --> P[Rootfs ARMHF + estado restaurado]
 M --> S[Private D-Bus / Edisks / storage broker]
 M --> R[Radio prepare / ConnMan / BlueZ]
 M --> D[MIDI bridge DDJ400]
 P --> E[EMain / Qt EGLFS]
 S --> E
 R --> E
 D --> E
 E --> L[EngineLoop PCM]
 L --> A[G6F2C audio bridge]
 A --> U[DDJ400 Master + Headphones]
 A --> REC[REC return]
 M --> Q[Cache QML ext4 persistente]
 Q --> E
 M --> SS[SoundSwitch diferido]
 H --> N[Namespace gestão Ethernet SSH]
```

## Serviços e caminhos
- `enginex-native-directboot-v54.service`: oneshot; valida preflight, inicia manager e confirma PCM.
- `enginex-native-manager-v5.service`: Type=exec; coordena runtime, recuperação, state save.
- `enginex-v2-midi.service`, `enginex-v2-audio.service`: bridges host. Áudio Type=exec, RR40.
- Sessões `enginex-v5-v52-YYYYMMDD-HHMMSS-{keeper,dbus,edisks,storage,emain,suite,...}.service`.
- Controle `/run/enginex-native-manager-v5/{prefix,keeper-pid,work,ready}`; `ready` não equivale a systemd active do EMain.
- Releases `/srv/enginex-v3/parallel-boot/releases/`; runtime compartilhado `/srv/enginex-v3/consolidated-native-v4/shared/runtime/g7a1`.
- Root guest temporário `/run/enginex-v5-v52.XXXX/root` existe no namespace do keeper. Acesso de diagnóstico via `/proc/$EMAIN/root` ou nsenter no keeper, não `df` do host.

## Sequência
Guard -> executor -> recuperação -> preflight -> keeper -> restauração -> compat hardware -> SoundSwitch preparação -> D-Bus -> MIDI cedo -> rádio paralelo -> Edisks + admissão USB -> join rádio -> MIDI ports -> netfilter -> cache QML -> overlay -> EMain -> suite -> audio prepare -> PCM RUNNING -> audio start + probe -> DDJ400 session -> ready -> probe Direct Boot -> serviços diferidos.

Somente o manager possui o lock de desenvolvimento `/run/enginex-v4-boot-development.lock` durante execução. Transições usam `/run/enginex-consolidation.lock`; Direct Boot possui lock próprio. Nunca iniciar outra sessão com keeper residual.

## Atualização DEV6B9

Suite executado UID/GID 65534, CPU3 nice19 I/O idle; EMain e bridge áudio independentes. Native Music preparador antes de Suite, gate no estado da release; fallback explícito sem DB física. Storage broker compartilhado n39 e monitor de hotplug permanecem originais. STEMS mounts oficiais preservados. Ver [pipeline](native-music.md) e [lifecycle](storage-lifecycle.md).
