#!/usr/bin/env bash
# Genera tráfico hacia el servicio para observar su comportamiento en Grafana.
# Uso: ./generar_carga.sh IP_PUBLICA [segundos] [concurrencia]
set -euo pipefail

HOST="${1:?Indica la IP pública de la VM}"
DURACION="${2:-180}"
CONCURRENCIA="${3:-20}"
FIN=$(( $(date +%s) + DURACION ))

echo "Enviando tráfico a http://${HOST} durante ${DURACION}s con ${CONCURRENCIA} procesos..."
for _ in $(seq "$CONCURRENCIA"); do
  (
    while [ "$(date +%s)" -lt "$FIN" ]; do
      curl -s -o /dev/null "http://${HOST}/"
      curl -s -o /dev/null "http://${HOST}/pagina-inexistente"
    done
  ) &
done
wait
echo "Carga finalizada."
