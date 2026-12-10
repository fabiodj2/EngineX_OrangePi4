# Scripts

`status-orangepi.sh` — diagnóstico read-only da plataforma provisionada. Execute com `sudo nsenter -t 1 -n -m -- bash status-orangepi.sh`. Mostra unidades, seleção efetiva, binário de áudio, PCM e guard de rede. Não instala nem reinicia serviços. Requer os caminhos existentes no Orange Pi. Revise a saída antes de divulgar.

Harnesses históricos permanecem nos logs privados do operador; não estão incluídos neste pacote. Ver [runbook](../docs/runbook.md) e [exportação](../docs/source-export.md).
