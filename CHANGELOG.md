# Histórico de desenvolvimento

## Nov/2026 — bring-up (histórico relatado)
- QEngine/EngineX-OS, rootfs JC11, compat DT/IIO, áudio e MIDI, primeiros boots RK3399.
- R910/R911: LEDs, hot cues, áudio, PFL, modos, SHIFT e Instant Doubles; validações parciais e pendências.
- R913: Wi-Fi/ConnMan, namespace, NAT e DNS; HTTPS técnico aprovado.
- R917/R918: SoundSwitch, boot, restauração de pads, regressão LED e ledfix candidato.

## Dez/2026 — arquitetura interna e RC2
- Migração de SSD para eMMC e plataforma V5; estado independente e contratos de recuperação.
- N45J28N/O2/P/P3/Q0: estabilização REC, recuperação e cold start.
- N45J28T/U2/U3C/U3D/V1: consolidação RC2, causa shutdown, persistência, safe shutdown final; REC +3,5 dB.
- N45J29B/C1/C2A/C2B/C3: auditoria retenção, arquivo SSD, USB hotplug e recuperação RC2; D: boot profiling.

## 08/12/2026 — RC3 development
- J30A/A2/B1/B2/B3/C/C2: baseline, early audio prepare, auditoria RBTV/UI hook, DEV4A 37,753 s.
- D2/D2A/D2B: Mesa cache, recuperação SSH, DEV4B 38,784 s.
- E1–E5: logs/trace EMain, QQmlThread, inventário QML, CPU/GPU.
- F1–F4B: cache ext4, permissões, contrato de persistência, caminho nativo.
- F5–F5E: falha tempfile, residual loop, archive isolado, os-only, recovery helper.
- F6B/F6D: DEV4C3 cold 47,756 s, 1082 arquivos.
- F7: warm 35,160 s, bytecode reutilizado, SHA/mtime intactos.
- F8: DEV4C4 publicada sem debug. F9 preflight falhou por PREV; F9B corrigiu, 36,190 s e PCM/cache PASS.
- G1/G2: caminho crítico e auditoria fonte/threads.
- G3: DEV4D1 publicada, probe fast 5/5, 749 ms economia mediana; negativo proprietário rejeitado.
- G4: script de ativação proposto; não há retorno confirmando execução.

Ver validation/evidence.md para o índice resumido de evidências. Etapas sem arquivo bruto local estão registradas a partir dos relatos da conversa, não reconstrução fictícia de código.

## 09/12/2026 — Native platform 5.7 e Native Music

- J31: identidade local e About, DEV6B4 físico 9/9; promoção permanente e reboot relatados. Sem alteração de licenças/identidade de autenticação.
- J32A/B/C: inventário Suite, biblioteca padrão inexistente, socket privado sem acesso; DEV6B7 corrige acesso ao socket sem elevar UID/capabilities.
- D/D2: backup SQLite online dos quatro DBs; áudio sintético autorizado 120 BPM.
- E/E1/E2: laboratório chroot e rede privada, executor sem privilégios, inventário de API e análise.
- F1–F3: FLAC sintético, contrato de upload autenticado e leitura do fonte Go.
- F4: análise chega a importação, falha por lock de volume em /run. F5: lock específico precriado e importação integral bem-sucedida.
- F6/G1: auditoria de referências PlaylistEntity por UUID; referências externas legítimas preservadas, nenhum reparo arbitrário.
- G2B–G4: algoritmo de lock, preparador privilegiado, seletor de mídia, validação de identidade e capacidade.
- G5A: DEV6B8 com STEMS oficial montado; G5B/C2: contrato preparador/consumidor, 13 cenários simulados relatados.
- G6: pacote Native Music 1.0.0; G6A3 falha no acesso ao binário após drop UID; G6A4 identifica assertion; G6A5 corrige travessia nos pais da sandbox e completa importação.
- G7/G7A: auditoria base DEV6B8, construção DEV6B9 com state/cache/static independentes, gate físico desabilitado.
- G7B/C: primeiro boot aprovado, 10/10 testes físicos, áudio/rede e mounts STEMS aprovados, 17 descritores DB EMain e zero Suite na USB.
- G7D/E: broker, transações, journal, timeout, revogação, supressão e hotplug auditados; fonte original preservada.
- G7E2: fonte Go demonstra SIGTERM, HTTP Shutdown e Jobs.Close; coleta Mac parcialmente corrompida, não repetir como PASS integral.
- G7F: teste de SIGTERM durante análise proposto; sem retorno até esta documentação.
