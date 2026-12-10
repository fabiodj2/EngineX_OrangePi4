# Native Music v1.0.0

## Problema original

Suite web retornava “pipeline is not configured”. A biblioteca default `/media/enginex-sd-cache/Engine Library/Database2/m.db` não existia. O socket rb-ondemand também falhava por permissão em `/run/enginex`; correção separada DEV6B7. Não se trata de autorização para baixar áudio de serviços de terceiros. Escopo homologado: arquivos locais sintéticos/autorizados.

## Componentes

Pacote `/srv/enginex-v3/platform-services/native-music/v1.0.0`:

| Arquivo | Responsabilidade |
|---|---|
| `suite-storage.py` | Identidade da mídia autorizada, montagem, DB SQLite, espaço >=512 MiB, diretórios sem symlink |
| `suite-volume-lock.py` | Lock root-preparado, nome por device/inode em hexadecimal, arquivo regular 0600 UID/GID 65534, O_NOFOLLOW, nlink=1 |
| `prepare-suite-music.py` | Preparação privilegiada no namespace guest, JSON atômico root 0644 em `/run/enginex-music-storage.json` |
| `suite-music-arguments.py` | Revalidação após chroot e drop UID; argumentos DB/downloads ou fallback explícito |
| `exec-suite-native.py` | Executor com UID/GID 65534, NNP, caps zero, CPU 3 |
| `generate-integration.py` | Gera patch manager e módulos, não altera base |

```mermaid
flowchart TD
 A[Manager / gate] --> B[Preparador privilegiado]
 B --> C{Mídia e DB válidos?}
 C -->|sim| D[Lock + JSON root]
 C -->|não| F[Fallback sem biblioteca]
 D --> E[Executor nobody]
 E --> G{Revalidação}
 G -->|PASS| H[Suite DB e downloads USB]
 G -->|FAIL| F
 H --> I[Upload autorizado]
 I --> J[Analyzer / waveform / beatgrid]
 J --> L[Importação SQLite transacional]
```

Paths reais: `/media/ENGINEOS/Engine Library/Database2/m.db`, `/media/ENGINEOS/Music/Stream`. Fallback `/run/enginex-music-disabled/Engine Library/Database2/m.db` e `/data/enginex/Stream` (não confundir desabilitar importação com bloquear toda atividade de cache interna). O preparador usa identidade local autorizada e não concede acesso a mídias arbitrárias. Lock não deve ser removido enquanto houver possibilidade de usuários concorrentes; existência não significa posse.

## Laboratório G6A5

- Namespace de montagem, rede apenas loopback, IPC privados; tmpfs root 128 MiB, mídia 768 MiB. Cópia dos quatro DBs, não originais. Suite real com CPU3, nice19, io idle; embedded deemix/prolink desativados no ensaio.
- G6A3: UID/GID e drop privilégios PASS; `os.access(binary, os.X_OK)` FAIL por travessia. G6A5: pais root 0755 e dados privados 0700; binário 0755, /run não gravável pelo Suite. Nenhuma flexibilização de assertions.
- API autenticada `GET /api/jobs`, upload local `POST /api/drop?drive=ENGINEOS&playlist=...` multipart file; monitoramento job, `GET /api/jobs/{id}/waveform`. Não divulgar access-token nem credenciais.
- Job analyzing 0,65 → done 1.0. FLAC 44.100 Hz, 705.600 samples, duração 16 s, 120 BPM; RGB 1680, overview 1024; beatgrid estrutura 2, bandPeaks 3. Confiança tonal 0,0062698 (~0,63%): não homologada.
- DB m.db 66→67 tracks, id 95, título JC11-TEST-120BPM, isAnalyzed=1, blobs 85/121/62 bytes. quick_check e foreign_key_check PASS; backups originais SHA intactos; áudio/rede PASS; exit 0.

## Banco e referências

Database2 contém m.db, stm.db, sm.db, hm.db. Backup online SQLite read-only com timeout e verificação de integridade. `PlaylistEntity` usa databaseUuid + trackId; ID numérico isolado pode representar outro banco. G1 preservou 19.176 referências externas relatadas, zero órfãos locais no ensaio. Não ajustar sequências nem excluir referências sem identidade UUID.

## Produção

DEV6B9 integra módulos, mas requer gate `ENABLE_NATIVE_MUSIC` no estado da release para preparação da biblioteca física. Não criar esse marcador até validar lifecycle, concorrência, mídia real e recuperação. Teste não comprova downloads externos, playback no EMain, qualidade tonal ou hotplug.
