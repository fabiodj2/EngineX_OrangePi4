# Cache QML persistente

Qt 6.7.2 ARMHF. Inventário E5: 2376 QML (~11,75 MiB), 55 .so, 55 qmldir; não significa que todos carreguem. Trace E3/E3A: gap ~8,3 s, main CPU ~1,62 s e futex, QQmlThread ~6,3 s; hipótese de compilação QML, não prova isolada.

Imagem `/srv/enginex-v3/platform-services/qml-runtime-cache/dev4c/qt-6.7.2-armhf.ext4` 128 MiB lógica, ext4 loop autoclear, alvo `/data/enginex/ui/qml-cache`. Montada após rbind `/data` para `/media/az01-internal`, de modo que alias não recebe mount. Diretórios pai UID 65534 modo 755: EMain UID0 sem caps não pode criar child; mount root-owned 0700 resolve sem alterar permissões pai.

Variáveis `QML_DISK_CACHE_PATH=/data/enginex/ui/qml-cache`, `QML_DISK_CACHE=aot,qmlc`, sem FORCE/DISABLE; DEV4C3 debug true e DEV4C4 false. Hook UI contém possível redirecionamento condicional para caminho nativo, não comprovado em todas as execuções. Executor usa probe os.open O_EXCL, write, close, unlink após chroot sem import adicional. Cache mount/probe não fatal no design.

## Evolução
- DEV4B Mesa seed 36 arquivos ~1,33 MB: nenhuma melhoria comprovada em teste único.
- DEV4C caminho /run: falha no diagnóstico host; cache vazio após rollback.
- DEV4C1 caminho nativo, tempfile ausente no guest; DEV4C2 correção os-only; DEV4C3 recuperação de sessão failed.
- F6B cold: 47,756 s, 1082 .qmlc, 9641712 bytes, 2446 eventos de log.
- F7 warm: 35,160 s, todos SHA/mtime idênticos, 1081 mapeados, zero novos/perdidos/regravados; 573 eventos, 191 missing timestamp/save errors, 186 generated load errors e 2 QRC load errors (contadores sobrepostos).
- F9B DEV4C4: 36,190 s, debug false, mesmo inventário e mapeamento; ausência de logs não significa ausência de erros de compilação dinâmica.

Generated.qml sem timestamp não deve contornar validação Qt. Não limpar cache como rotina. Para mudança de firmware/Qt, validar compatibilidade e planejar regeneração, preservando rollback. Cache em reboot de sistema ainda precisa ser demonstrado.

## Atualização 5.7

DEV6B4 reboot/cache relatado PASS. DEV6B9 criou imagem ext4 independente `dev6b9-engine5402/qt-6.7.2-armhf-engine540.ext4` a partir de tamanho anterior, sem copiar filesystem montado. Primeiro boot G7B 59 s de espera por ready; não comparar diretamente com Direct Boot warm. Reboot completo B9 pendente.
