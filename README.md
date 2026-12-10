# JC11 CHATGPT — ENGINEOS DDJ-400

**Plataforma experimental de DJ standalone | Orange Pi 4 LTS · RK3399 · ARM64/ARMHF**

![Status](https://img.shields.io/badge/status-DEV6B9%20homologada-blue) ![Hardware](https://img.shields.io/badge/hardware-DDJ--400-lightgrey) ![Native%20Music](https://img.shields.io/badge/Native%20Music-sandbox%20PASS-green)

Documentação técnica de um projeto independente de integração de hardware DJ, Linux embarcado e ambiente de compatibilidade JC11 (Denon PRIME 4). Objetivo: plataforma standalone de baixo custo, desempenho previsível, baixo impacto de serviços auxiliares e recuperação verificável. Não é produto oficial de inMusic, Denon ou Pioneer DJ.

## Estado em 10/12/2026

- **Última release operacional comprovada: v5.7-dev6b9**. Primeiro boot aprovado e homologação física 10/10.
- Engine 5.4.0 / Suite 5.4.0.2; Native Music 1.0.0 integrado, importação em mídia física desabilitada por padrão.
- Importação local autorizada em sandbox: áudio FLAC 44,1 kHz, 16 s, 120 BPM, waveform, beatgrid e SQLite aprovados.
- Próximo marco: N45J32G7F, teste de SIGTERM durante análise em sandbox; comando proposto, resultado não recebido.
- Seleção DEV6B9 temporária em `/run`; promoção permanente e novo reboot ainda não homologados.

## Diagrama

```mermaid
flowchart LR
 H[Armbian ARM64] --> M[Manager V5]
 M --> K[Guest ARMHF]
 K --> E[EMain Qt]
 D[DDJ-400 MIDI] --> E
 E --> L[ALSA EngineLoop]
 L --> A[Bridge áudio REC]
 A --> D2[DDJ-400 Master / Phones]
 M --> S[Suite web UID 65534]
 M --> B[Storage broker]
 B --> U[USB autorizada]
 U --> E
 S -. Native Music em validação .-> U
 M --> P[Snapshots / QML / STEMS]
```

## Documentação

| Área | Documento |
|---|---|
| Estado e critérios de aprovação | [STATUS](STATUS.md), [matriz](validation/README.md) |
| Histórico e próximos marcos | [CHANGELOG](CHANGELOG.md), [ROADMAP](ROADMAP.md) |
| Hardware e firmware | [hardware-firmware](docs/hardware-firmware.md) |
| Serviços e boot | [architecture](docs/architecture.md), [critical-path](docs/critical-path.md) |
| Áudio, MIDI, rede | [audio](docs/audio.md), [midi](docs/midi.md), [network](docs/network-soundswitch.md) |
| Persistência e cache | [storage](docs/storage-recovery.md), [QML](docs/qml-cache.md) |
| Native Music | [pipeline](docs/native-music.md), [lifecycle](docs/storage-lifecycle.md) |
| STEMS | [stems](docs/stems.md) |
| Segurança e recuperação | [security](docs/security.md), [runbook](docs/runbook.md), [SECURITY](SECURITY.md) |
| Instalação e reprodução | [installation](installation/README.md), [exportação de fontes](docs/source-export.md) |
| Evidências e métricas | [referências](references/README.md), [evidências](validation/evidence.md), [benchmarks](benchmarks/README.md) |
| Releases e ferramentas | [releases](releases/README.md), [scripts](scripts/README.md), [contribuição](CONTRIBUTING.md) |

## Limites

Este repositório documenta o desenvolvimento; não é uma distribuição instalável nem contém a árvore completa de fontes da placa. Firmware, chaves, binários proprietários, bancos musicais, credenciais e logs brutos não são distribuídos. Utilize somente componentes e conteúdo para os quais possui autorização. A licença de cada componente de terceiros permanece aplicável. Nenhuma publicação remota foi realizada nesta entrega.
