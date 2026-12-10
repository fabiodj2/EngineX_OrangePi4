# Homologação

## DEV6B9 — G7B/C

| Teste físico | Resultado |
|---|---|
| Touchscreen/navegação | PASS |
| Load D1 | PASS |
| Load D2 | PASS |
| Play/Cue/Jog | PASS |
| Master/PFL | PASS |
| EQ/Filter/Crossfader | PASS |
| Pads/LEDs | PASS |
| Beat FX | PASS |
| Console web | PASS |
| USB reconhecida | PASS |

Resultado informado pelo operador e registrado no relatório G7C. Técnico: ready 59 s de espera, Suite fallback e segurança PASS, seed PASS, HTTP PASS, STEMS mounts PASS, PCM dinâmico e rede PASS. Não equivale a todos os modos MIDI, STEMS efetivo ou streaming externo.

## Native Music

G6A5: executor, auth HTTP 200, upload, análise, waveform, importação, integridade, produção intacta PASS. G7F proposto: SIGTERM, exit 0, shutdown medido, DBs íntegros, unmount, produção preservada; sem resultado.

## Critérios futuros

Eject: no forced/lazy unmount, sem jobs/FD do Suite, kernel unmount confirmado, revogação commit, mídia ejetada não readmitida até nova geração. EBUSY mantém mount. Hotplug: perda abrupta, UUID/generation alterada, recuperação journal, reinício de monitor. Concorrência: DB e playlist preservados, reprodução no EMain, comparação antes/depois. Reboot: seleção, snapshot, cache, audio/MIDI, rede, storage. REC: deltas endurance; STEMS: separação física.
