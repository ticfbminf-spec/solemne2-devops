# Solemne 2 — Solución DevOps automatizada y observable (versión Azure)

Aplicación web Flask interna con un flujo DevOps completo:

```
Git (GitFlow simplificado) → GitHub Actions (build + pruebas + validación IaC) → artefacto
→ Terraform (infraestructura en Azure) → Ansible (configuración + despliegue) → Prometheus/Grafana (monitoreo)
```

## Estructura

| Carpeta | Contenido |
|---|---|
| `app/` | Aplicación Flask con métricas Prometheus (`/`, `/health`, `/metrics`) y pruebas pytest |
| `.github/workflows/ci-cd.yml` | Pipeline: build y pruebas, validación de IaC, despliegue a Azure en `main` |
| `terraform/` | Grupo de recursos, VNet, subred, NSG, IP pública y VM Linux con llave SSH |
| `ansible/` | Roles `common`, `app`, `nginx` y `monitoring` |
| `monitoring/` | Prometheus, reglas de alerta, Grafana con datasource y dashboard provisionados |
| `evidencias/` | Espacio de trabajo para las capturas |
| `evidencias.pdf` | Evidencias organizadas y análisis final |

## Estrategia de ramas

| Rama | Uso |
|---|---|
| `main` | Versión estable. Cada push ejecuta CI y despliega a Azure. Protegida: solo recibe cambios por pull request con CI en verde |
| `develop` | Integración. Cada push ejecuta CI, sin despliegue |
| `feature/*` | Una rama por componente (app, pipeline, terraform, ansible, monitoreo). Se integran a `develop` por pull request |
| `fix/*` | Correcciones detectadas por el pipeline o durante la operación |

## Pipeline CI/CD

| Job | Cuándo | Qué hace |
|---|---|---|
| Build y pruebas | Siempre | flake8, pytest con cobertura mínima 80 %, reporte JUnit, artefacto `app-build` |
| Validar IaC y configuración | Siempre | `terraform fmt/validate`, sintaxis de Ansible, `promtool check config`, `docker compose config` |
| Despliegue en Azure | Push a `main` | Descarga el artefacto, ejecuta Ansible por SSH y verifica `/health` con la versión del commit |

Secrets del repositorio: `VM_SSH_PRIVATE_KEY`, `GRAFANA_ADMIN_PASSWORD`. Variables: `VM_HOST`, `VM_USER`.

## Decisión sobre el despliegue

La suscripción Azure for Students no siempre permite crear un service principal para GitHub Actions. Por eso Terraform se ejecuta desde el equipo del administrador y el pipeline despliega hacia la VM por SSH, con la llave privada guardada como secret de GitHub (alternativa indicada en el enunciado). Como los runners de GitHub no tienen IP fija, el puerto 22 queda abierto con autenticación solo por llave; Grafana y Prometheus solo aceptan la IP del administrador y `/metrics` está bloqueado en Nginx.

## Reproducir

Ver `terraform/README.md` y `ansible/README.md`. Al terminar: `terraform destroy`.
