# Releases e baselines

| Release | Escopo | Estado histórico |
|---|---|---|
| v5.6-rc2 | baseline protegida | permanente em fase anterior |
| v5.6-dev4c3/c4 | QML warm, debug off | histórico PASS |
| v5.6-dev4d1 | probe rápido | publicação histórica; ativação não demonstrada no pacote anterior |
| v5.7-dev6b4 | identidade local/About | físico 9/9 e reboot relatados |
| v5.7-dev6b7 | Suite ACL/run socket | correção e base Native Music |
| v5.7-dev6b8 | STEMS mounts | rollback base da B9 |
| v5.7-dev6b9 | Native Music integrado | boot e físico 10/10 PASS; gate off, runtime override |

Raiz releases `/srv/enginex-v3/parallel-boot/releases/`. B9 possui static compartilhada por sessão mas independente de B8, estado `persistent-state-dev6b9`, cache `dev6b9-engine5402`. Seed de B8 após shutdown. QML ext4 criado vazio (128 MiB lógico), static 4,4 GiB aparente/56 MiB alocado, release 492 KiB, cache inicial 4,5 MiB alocado, estado inicial 8 KiB, eMMC livre 4,4 GiB. Não copiar sparse com leitura integral em RAM. SHA256SUMS por release.

Rollback B8 preparado em G7B por restauração de overrides; não testado. Não promover B9 a permanente até validar critérios. Não inventar versões intermediárias não documentadas.
