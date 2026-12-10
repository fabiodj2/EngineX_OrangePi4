# Otimização do caminho crítico

G1/G2 DEV4C4: Direct Boot 36,190377 s; manager ready T+34,461; probe final T+36,181. O manager inicia T+1,108. Estágios medidos são intervalos entre logs, não CPU exclusiva.

| Evento | T+ segundos |
|---|---:|
| Preflight Direct Boot | 0,610 |
| FAT32 integrity PASS | 9,233 |
| QML cache integrado | 12,085 |
| EMain serviço iniciado | 12,479 |
| Audio prepare | 16,259 |
| PCM ready | 29,774 |
| Audio bridge stage | 29,970 |
| Audio cleanup | 31,135 |
| Audio ready | 32,858 |
| Manager ready | 34,461 |
| Direct Boot ready | 36,183 |

Maiores intervalos manager: PCM sync 13,708; audio bridge 4,331; preflight 2,138; FAT32 candidate 2,061; overlay 1,637; restore 1,523; suite 1,362; prepare 0,982. Não somar ganhos de atividades sobrepostas. G1 gap BlueZ→GUI 4,370 s não implica causalidade; G2 thread lifetime CPU não é perfil exclusivo do boot.

## DEV4D1
Probe final local `components/readiness/audio-readiness-fast.py`, alteração apenas `time.sleep(0.25)` → `0.0625`; cinco amostras mantidas. Direct Boot tenta rápido OU completo. Manager e V4 fallback mantêm original. G3 live mediana 404,746 ms vs 1153,827 ms, ganho 749,080 ms, 5/5 e PID errado rejeitado. `ERROR_LINE=314` esperado no teste negativo, não erro de publicação. G4 proposto mas não confirmado. Janela menor reduz capacidade de detectar falhas intermitentes; testar durante startup real.

## Próximas hipóteses
D2 retry polling sem reduzir janela integral; D3 preflight redundante sem dispensar SHA/guards; D4 admissão storage paralela somente com contrato de dependências; D5 profiling EMain e carregamento dinâmico. Metas 33/30/25 s experimentais. Não alterar clock, prioridade ou afinidade nesta fase.

## Atualização 5.7

DEV6B4 reboot relatado: kernel 5,097 + userspace 41,503 = 46,600 s; directboot 35,386; manager ready 34,302. DEV6B9 G7B ready wait 59 s após start, cache novo. Medidas de categorias diferentes, sem ranking direto.
