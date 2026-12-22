# Monitoreo

Monitoreo con herramientas open source, desplegado por Ansible en la VM:

| Componente | Función | Puerto |
|---|---|---|
| Prometheus | Recolecta métricas cada 15 s y evalúa reglas de alerta | 9090 (solo IP admin) |
| Grafana | Dashboard "Servicio interno - Solemne 2" provisionado automáticamente | 3000 (solo IP admin) |
| Node Exporter | Métricas de la VM (CPU, memoria, disco, red) | 9100 (local) |
| prometheus-flask-exporter | Métricas de la app en `/metrics` (peticiones, códigos HTTP, latencia) | 8080 (local) |

## Señales y alertas

| Alerta | Condición |
|---|---|
| `AplicacionCaida` | `up{job="app"} == 0` durante 1 min |
| `TasaErroresAlta` | más de 5 % de respuestas 5xx en 5 min |
| `LatenciaP95Alta` | p95 sobre 500 ms durante 2 min |
| `CPUAlta` | CPU sobre 85 % durante 2 min |
| `MemoriaBaja` | menos de 10 % de memoria disponible |
| `DiscoCasiLleno` | menos de 15 % libre en `/` |

`scripts/generar_carga.sh` produce tráfico para observar el comportamiento del servicio.
