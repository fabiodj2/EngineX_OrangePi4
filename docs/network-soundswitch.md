# Rede, Bluetooth e SoundSwitch

## Rede
Histórico R913I7/R913I8: módulo sprdwl_ng, scan Wi-Fi com rede aberta e protegida, 2,4/5 GHz, tentativas nl80211, autoconnect. Engine ConnMan inicialmente exibia No internet connection. Bridge veth/NAT e integração DNS em R913I8E/E2 permitiram nslookup/ping e HTTPS 200, conexões TLS 443. Serviços online na UI e estabilidade de longo prazo não comprovados. Não divulgar SSIDs ou credenciais em repositório público.

Arquitetura atual: Ethernet eth0 exclusiva do namespace `/run/netns/enginex-management`, SSH gestão; wlan0 no host. Guard `/srv/enginex-v3/network-management/v1/bin/network-guard.sh` e monitor `/srv/enginex-v3/network-management/boot/monitor-start-guard.sh`. Não mudar topologia em benchmark. Wi-Fi SSH já caiu durante transição; usar Ethernet gestão e `systemd-run` independente. Restore Wi-Fi bounded (`nmcli radio on`, rfkill unblock, managed/autoconnect) sem exigir associação imediata.

Rádio iniciado em paralelo com storage; manager exige sucesso do job e donos D-Bus `fi.w1.wpa_supplicant1`, `net.connman`, `org.bluez` antes de EMain. Aviso BlueZ na UI não prova gargalo causal nem funcionamento Bluetooth completo.

## SoundSwitch
Problema histórico: seleção de fonte retorna ao início; backend chama copySSFilesFromDrive/applyDataSource e `systemctl restart soundswitch`, mas guest tem /run privado, sem systemd do host. D-Bus privado. Arquitetura evoluiu para gateway e inicialização diferida. G1: serviço deferred inicia T+34,523 e fica ativo T+51,872; gateway T+51,381/51,475. Não está no caminho crítico principal. Estado `data/SoundSwitchData` persistido. Testes DMX físicos e fluxo completo de mídia permanecem pendentes.
