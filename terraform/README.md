# Terraform (Azure)

Define la infraestructura del servicio en Microsoft Azure (suscripción Azure for Students).

| Archivo | Contenido |
|---|---|
| `providers.tf` | Versión de Terraform y proveedores `azurerm` y `local` |
| `variables.tf` | Variables de la solución (región, tamaño de VM, rangos de red, orígenes permitidos) |
| `main.tf` | Grupo de recursos, red virtual, subred, NSG, IP pública, NIC y VM Ubuntu 24.04 con llave SSH |
| `outputs.tf` | IP pública, comando SSH y URLs del servicio y del monitoreo |
| `inventory.tftpl` | Plantilla con la que Terraform genera `ansible/inventory.ini` |
| `terraform.tfvars.example` | Ejemplo de valores no sensibles |

## Uso

```bash
az login --use-device-code
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
cp terraform.tfvars.example terraform.tfvars   # completar admin_cidr
terraform init
terraform fmt -check
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform destroy   # al terminar
```

El estado (`*.tfstate`) y `terraform.tfvars` no se suben al repositorio.
