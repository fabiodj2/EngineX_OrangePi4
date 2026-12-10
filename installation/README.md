# Instalação e reprodução

## Pré-requisitos conhecidos

Orange Pi 4 LTS RK3399, alimentação adequada, eMMC, tela 1280×800, DDJ-400 USB, Armbian 26.8.3 Debian 13 trixie ARM64, kernel 6.18.44 CONFIG_COMPAT, ALSA, DRM Rockchip/Panfrost, systemd, Python 3, util-linux, coreutils. Firmware/rootfs legalmente obtido pelo operador. Não é lista de dependências completa para instalação limpa.

## Plataforma existente

1. Acesso SSH por Ethernet de gestão usando sua chave e endereço locais; não divulgar credenciais.
2. Execute `sudo bash scripts/status-orangepi.sh` após copiar o script para a placa.
3. Compare a release e os serviços com [STATUS](../STATUS.md). Consulte [runbook](../docs/runbook.md) para transições e recuperação.
4. Não aplicar os scripts de laboratório sobre um sistema diferente sem validar paths, unidades, identidade e espaço.

## Instalação do zero (pendente)

Ainda falta exportar código próprio e contratos de build, manifestos de pacotes, compatibilidade ARMHF, rootfs e overlays autorizados, provisionamento USB/MIDI/ALSA/DRM, serviços e testes. Não fornecemos imagem bootável nem tutorial que simule uma instalação já reproduzida. Ver [source-export](../docs/source-export.md).

## Publicação GitHub

Extraia o ZIP numa pasta nova. Revise o conteúdo e as licenças. Crie um repositório vazio, inicialmente privado, e execute `git init`, `git add .`, `git commit -m "Document DEV6B9 development"`, configure o remoto real e faça push somente após revisão. Não misture esta documentação automaticamente com uma árvore de firmware existente.
