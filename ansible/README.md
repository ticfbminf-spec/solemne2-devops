# Ansible

Configura la VM aprovisionada por Terraform. El playbook `site.yml` aplica cuatro roles:

| Rol | Qué hace |
|---|---|
| `common` | Actualiza paquetes, instala dependencias base y crea 2 GB de swap |
| `app` | Crea usuario de servicio, copia la app, instala dependencias en venv, la deja como servicio systemd (Gunicorn) y verifica `/health` |
| `nginx` | Proxy inverso en el puerto 80 y bloqueo público de `/metrics` |
| `monitoring` | Instala Docker y Node Exporter, copia `monitoring/` y levanta Prometheus + Grafana |

## Uso

```bash
ansible-galaxy collection install -r requirements.yml
ansible -m ping web                      # inventory.ini lo genera Terraform
read -rs GRAFANA_ADMIN_PASSWORD && export GRAFANA_ADMIN_PASSWORD
ansible-playbook site.yml
ansible-playbook site.yml --tags app     # solo redesplegar la aplicación
```

El pipeline de GitHub Actions ejecuta este mismo playbook en el despliegue.
