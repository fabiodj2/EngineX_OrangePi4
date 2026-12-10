# Hardware, sistema e firmware

| Componente | Configuração observada/histórica |
|---|---|
| SBC | Orange Pi 4 LTS, RK3399, PMIC RK808, 5 V DC |
| CPU | 4 Cortex-A53 + 2 Cortex-A72; 1,416 / 1,8 GHz performance |
| GPU | Mali-T860, Panfrost, rockchip-drm, Mesa 24.0.7 |
| SO | Armbian 26.8.3, Debian 13 trixie, kernel 6.18.44, aarch64 |
| Compat | CONFIG_COMPAT=y, páginas 4096 bytes, ARMHF guest |
| Tela | 1280×800; Qt 6.7.2 EGLFS/KMS/GBM, GLES 3.1 |
| RAM | ~3,8 GiB disponível ao sistema, swap ~1,9 GiB |
| Controlador | Pioneer DDJ-400, USB 2b73:0026, MIDI e áudio 4 canais 44,1 kHz |
| Áudio host | es8316c, HDMI, DDJ400, EngineLoop |
| eMMC | /srv/enginex-v3; root atual identificado por UUID <UUID-local> |

Não confundir o antigo layout `/mnt/az-data` (SSD de desenvolvimento) com a plataforma interna atual. Nomes `/dev/mmcblk*` variaram; usar UUID e `findmnt` para identificar.

## Histórico de integração
- Referências QEngine (Peyton-C/QEngine) e EngineX-OS (Cd1s/EngineX-OS).
- Firmware histórico PRIME4-5.3.0-Update.img e EngineX-OS PRIME4-5.3.0.5. Rootfs ext4 extraído com `extract_az01_rootfs.py`, inventariado por debugfs/dumpe2fs; `/usr/Engine` e bibliotecas.
- Compatibilidade de identificação JC11 / identidade de laboratório / rk3288 mediante fake DT e dtshim. Isolamento IIO/ADC para impedir leitura incompatível de hardware; não simular acesso irrestrito a /dev/mem.
- Primeiros boots com dtshim, alsashim e quitshim; stembox desabilitado no clean boot histórico.
- Execução histórica EMain: `/usr/Engine/Engine -skipFirmwareUpdate -demoDriveDir /usr/Engine/Content/DemoDevice -d0`; cwd `/usr/Engine`, HOME=/root.
- Preload observado: `/root/dtshim.so:/root/alsashim-r8b.so:/root/quitshim.so:/data/beatfx/montero.so:/data/enginex/lib/libengine-ui-hook.so:/root/libenginex-netfilter.so`.

## Identidades de artefatos registradas
- EMain SHA256 `51dd0cc10bcfae46edf4e94e889facd0a510785f1cbcb91d6cacb604b5283b1a`
- Qt Qml 6.7.2 SHA256 `3b027f134a67ebfed27f6e516b1e96b3e6c99844f80aeb6955adb45718635da4`
- UI hook SHA256 `5077d7caf6c67836f8297026126afd9d4212ddafc56133c60c6b3953d8c89914`

Valores históricos, verificar contra instalação atual antes de usar. DMC DT desabilitado; clock DDR observado 856 MHz não comprova taxa efetiva nem máximo. Não alterar DDR, overclock ou afinidade sem medição.

## Atualização DEV6B9

Engine 5.4.0, Suite 5.4.0.2 (SHA256 `c30a95b72833b4dfc4c063c519939d6946820a500e825310dd2186cc73f1433e` observado em G7). A identidade de artefatos acima é histórica. Preload adicional `/root/dbtrace-r6b7.so` preservado na B9 para diagnóstico. Não inferir compatibilidade de hardware diferente sem testes.
