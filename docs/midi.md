# DDJ-400 MIDI, pads e LEDs

Mapeamento histórico a partir de `JC11_Controller_Assignments.qml.reference`, referência Denon MC6000MK2. Bridge ALSA MIDI com portas `JC11_Controller`, `JC11_Mixer` e FIFO `/run/enginex-v2-midi/commands.fifo`. Beat FX IPC bind read-only em `/data/beatfx/ipc`. Ferramentas de inspeção: `aconnect -l`, `aseqdump -l`.

| Etapa | Resultado histórico |
|---|---|
| R910C2 | 8 LEDs por deck, intensidade mínima, apagar, player OK |
| R910C3B/C | Hot Cues criar/acionar/excluir/atualizar, independência PASS |
| R911C4 | inventário PadModeSelect, Shift, Load, ActionPads, Sync, DeckConfig, MixerChannelCore |
| R911C5A/B | PFL LEDs CUE por canal PASS, independentes |
| R911C6 | SHIFT funções secundárias incompletas; LOAD físico e touch PASS; Instant Doubles FAIL |
| R911C7B/C/D | transições CUE/LOOP/SAMPLER e independência; feedback SysEx capturado |
| R918D | Hot Cue, Beat Loop, Beat Jump, Sampler e retorno ao Hot Cue PASS em ambos decks; LEDs FAIL |
| R918D3 | candidato ledfix construído; confirmação física não disponível neste pacote |

Pendências: LEDs pads todos acesos em alguns modos e CUE apagado na regressão R918D; KEYBOARD, PADFX1/2, KEY SHIFT, SHIFT+CUE, Instant Doubles. Não inventar tabela de notas MIDI completa: extrair fonte e captura real do bridge antes de documentar byte a byte. Testar deck 1 e 2 separadamente, retorno de modo, SHIFT, carregamento, feedback e áudio simultâneo.

## Atualização DEV6B9

G7C físico 10/10 inclui pads/LEDs, Play/Cue/Jog, Load ambos decks, EQ/filter/crossfader e Beat FX PASS. Isso supera a regressão geral observada anteriormente, mas não comprova cada modo ou combinação SHIFT/Instant Doubles.
