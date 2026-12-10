# Exportação de fontes e reprodutibilidade

Este pacote não substitui o código do dispositivo. Antes de publicar uma distribuição, exportar somente fontes próprias autorizadas e revisar licenças/segredos. Inventário necessário: manager/directboot, executores, shims, MIDI e áudio, storage broker e hotplug, Native Music, scripts de snapshot, contratos systemd, versões de dependências, testes e build flags. Não exportar rootfs, firmware, chaves, licenças, DBs, estado de usuários, logs brutos ou binários de terceiros.

## Inventário read-only no host

```bash
INT=/srv/enginex-v3
REL="$INT/parallel-boot/releases/v5.7-dev6b9"
(cd "$REL" && sha256sum -c --quiet SHA256SUMS)
find "$REL" -type f   \( -name '*.sh' -o -name '*.py' -o -name '*.c' -o -name '*.h' -o -name '*.qml' \) -printf '%P\n' | sort
uname -m; uname -r
cat /etc/os-release
```

Revisar arquivos individualmente antes de git add. Registrar commit, toolchain, SHA256 do artefato e dependências. Scripts de produção referenciam paths existentes e não são instaladores universais. Código Go de referência EngineX-OS commit `d2013d7462f22a6aa7357255e3a2e490b86467b7`; equivalência com Suite instalado não demonstrada. Não aplicar patches upstream automaticamente.
