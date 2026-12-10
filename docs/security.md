# Segurança e isolamento

- EMain ARMHF executado em chroot e namespace dedicado; executor remove capabilities efetivas/permitted/bounding, grupos suplementares e aplica NoNewPrivs. G2 confirma CapEff/CapBnd zero e NNP=1 no contrato.
- systemd DevicePolicy strict e dispositivos explicitamente permitidos; DRM/ALSA e rfkill conforme contrato. RestrictNetworkInterfaces=lo wlan0 no EMain. Não adicionar capabilities para resolver problemas de permissões de cache.
- Cache ext4 `rw,nosuid,nodev,noexec,noatime`, root:root 0700, mount privado. Sem QML_FORCE_DISK_CACHE; respeitar verificação nativa Qt.
- Ethernet gestão isolada; não transferir interface durante transição. Guards obrigatórios antes/depois. SSH não depende do Wi-Fi do player.
- Releases com SHA256SUMS; não editar versão já publicada. Criar nova release, validar diff, sintaxe, testes e rebase de paths.
- Override manager runtime deve zerar ExecStart e ExecStopPost antes de definir caminho novo (evita dois hooks). RC2 permanente mantida em /etc/systemd/system; testes em /run.
- Não publicar logs brutos sem revisão: podem conter endereços, identificadores de mídia, caminhos, nomes de rede e detalhes do ambiente. Não há garantia de anonimização.
- Firmware e bibliotecas de terceiros não redistribuídos neste pacote; referências não conferem licença de redistribuição.

## Atualização DEV6B9

Suite UID/GID 65534, NNP1, caps zero, CPU3. Preparador root separado; não adicionar CHOWN ao Suite. Broker host possui privilégio e autentica EDisks, que opera sem caps; não desabilitar sua política. G7B seleção runtime e rollback preparado; não confundir com RC2 histórica permanente. Gate Native Music off até homologação lifecycle.
