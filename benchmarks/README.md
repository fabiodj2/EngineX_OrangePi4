# Benchmarks

| Release | Direct Boot s | Contexto |
|---|---:|---|
| RC2 | 41,925 | controlado, manager 39,111 |
| DEV4A | 37,753 | early audio prepare, manager 35,013 |
| DEV4B | 38,784 | Mesa seed, manager 35,999 |
| DEV4C3 cold | 47,756336 | geração bytecode |
| DEV4C3 warm | 35,15993 | recorde, 26,38% menor que cold |
| DEV4C4 warm | 36,190377 | debug desligado, 13,68% menor que RC2 |
| DEV4D1 | — | somente probe isolado; startup não medido |

RC2 reboot autônomo histórico: 71,067 s (kernel 5,182, userspace 65,884), ready uptime 56,943, Direct Boot 45,011. Não comparar diretamente reboot total com restart player. DEV4C4 RSS ~786,64 MiB logo após startup, ~843 MiB depois; diferença temporal impede atribuição de ganho permanente de memória. Cache virtual mapeado ~11,34 MiB. EMain swap zero nas coletas.

Metodologia: monotonic ActiveEnterTimestamp − ExecMainStartTimestamp do Direct Boot, mesmas condições, registrar cold/warm, estado de mídia, versão e temperatura. Repetir pelo menos três vezes por candidata, mediana e dispersão; testar reboot completo separadamente. Não executar drop_caches em player ativo.

## Atualização 5.7

DEV6B4 reboot 46,600 s total (histórico relatado), Direct Boot 35,386 s. DEV6B9 G7B ready wait 59 s, cache novo; não é benchmark equivalente. Ver [evidências](../validation/evidence.md).
