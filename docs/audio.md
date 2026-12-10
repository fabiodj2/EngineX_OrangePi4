# Áudio, PCM e REC

```mermaid
flowchart LR
 E[EMain 16 canais internos] --> P[EngineLoop pcm0p]
 P --> C[EngineLoop pcm1c]
 C --> G[G6F2C]
 G --> M[DDJ400 pcm0p: Master / Phones]
 G --> R[REC return ring]
 D[MIDI commands FIFO] --> G
```

Contrato atual: `ddj400-audio-g6f2c-rec hw:EngineLoop,1,0 hw:DDJ400,0,0 /run/enginex-v2-midi/commands.fifo`. Master +6 dB, headphone +6 dB, VU master −3 dB, REC +3,5 dB. Main queue 4096, prefill 512; REC ring 8192, prefill 2048, REC RR20, bridge RR40. Capture/playback principais bloqueantes; REC nonblocking. EMain threads de áudio RR/FIFO49 observadas. Não alterar prioridades indiscriminadamente.

G6F2C SHA256 `4c3fef2b1f2dedd4984dc4f0562228cac207f8fe1321e68962e9c0612ae7706e`. Fallback G6F1 `fd78180a40ccc8a665d7e4a6b84979f55aa0296706597510b3e3a3ae6e758de9` em `consolidated/shared/components/persistent/bin/ddj400-audio-g6f1`.

## Contrato de sessão
`components/audio/bin/session-audio.sh prepare`: cria override runtime de forma exclusiva, daemon-reload, valida G6F2C. `start`: exige override igual ao contrato, PCM previamente validado pelo manager, inicia áudio, verifica exe e REC_GAIN_DB. Cleanup restaura configuração G6F1 para fallback, sem reiniciar processo G6F2C ativo. Por isso `systemctl show ExecStart` pode apontar G6F1 enquanto `/proc/$PID/exe` comprova G6F2C.

PCM readiness: `/proc/asound/EngineLoop/pcm0p/sub0/status` pertence ao EMain; `pcm1c` e `/proc/asound/DDJ400/pcm0p/sub0/status` pertencem ao bridge. Probe original verifica RUNNING, proprietário, progressão hw/appl em cinco amostras, quatro intervalos de 250 ms. Manager aguarda PCM por polling 200 ms, só então inicia áudio. DEV4D1 altera apenas probe final Direct Boot para 62,5 ms ×4; fallback completo se falhar.

## Testes
R910C4A histórico: master e pré-escuta ambos decks, mix/level, crossfader, isolamento, sem distorções. REC físico 11/11 com +3 dB; +3,5 dB escolhido e nova homologação física de ganho dispensada. Endurance anterior ~4h04: capture/playback 646176256, XRUNs 0, ring_full 0, recovery_failures 0; REC dropped 17152 (~389 ms se frames a 44,1 kHz), erros e clipping 0. Não é PASS integral. G3 22680064 frames (~8,57 min), dropped/xruns/clipping 0. Ring_empty é contador esperado no desenho, interpretar juntamente com erros reais.

## Próximo teste
Sessão prolongada com contadores iniciais/finais, carga de UI, reprodução, REC e temperatura; registrar deltas dropped, xruns, errors, clipping e duração. Não confundir janela curta com endurance.
