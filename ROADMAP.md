# Roadmap de desenvolvimento

## Prioridade imediata: Native Music Lifecycle

1. G7F: confirmar encerramento real do binário em sandbox durante análise, status de saída, tempo, integridade dos quatro DBs e unmount normal. Corrigir harness se necessário; não confundir job terminado com cancelado.
2. Projetar admissão fechada durante eject, supervisão de shutdown fora do lock do registro, confirmação de ausência de processos/handles e geração de mídia. EBUSY preserva montagem; não assumir retry da UI.
3. Validar cenários de timeout, job ativo, falha de unmount, desaparecimento abrupto, troca de geração, reinício e recuperação journal; testar com mídia de laboratório.
4. Confirmar concorrência SQLite e comportamento do EMain com biblioteca atualizada; testar reprodução/waveforms, playlists e ejection real. Só então habilitar gravação autorizada em USB física.
5. Consolidar seleção permanente, reboot, rollback efetivo e baseline com evidências.

## Outras frentes

- STEMS: validar separação efetiva e consumo de CPU/memória, não apenas mounts.
- Áudio: endurance REC, deltas de drops/xruns/clipping; ganho +3,5 dB mantido.
- MIDI: testes específicos SHIFT, Instant Doubles, modos secundários e LEDs por estado.
- Wi-Fi, Bluetooth, SoundSwitch DMX: homologação funcional.
- Boot: repetir cold/warm/reboot com métricas separadas; meta experimental 25 s, sem overclock indiscriminado.
- Exportar fontes próprias verificadas, dependências, unidades e build reproduzível; documentação em inglês pode ser acrescentada depois.
