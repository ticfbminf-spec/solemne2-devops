variable "project_name" {
  description = "Prefijo usado en el nombre de todos los recursos"
  type        = string
  default     = "solemne2"
}

variable "environment" {
  description = "Nombre del ambiente que se aprovisiona"
  type        = string
  default     = "produccion"
}

variable "location" {
  description = "Región de Azure permitida por la suscripción Azure for Students"
  type        = string
  default     = "westus2"
}

variable "vm_size" {
  description = "Tamaño de la VM (serie B por la cuota reducida de vCPU)"
  type        = string
  default     = "Standard_B2ats_v2"
}

variable "admin_username" {
  description = "Usuario administrador de la VM Linux"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Ruta a la llave pública SSH que se instala en la VM"
  type        = string
  default     = "~/.ssh/solemne2_azure.pub"
}

variable "ssh_source_cidr" {
  description = "Origen permitido para SSH (22). Debe incluir los runners de GitHub Actions"
  type        = string
  default     = "*"
}

variable "admin_cidr" {
  description = "IP pública del administrador (formato x.x.x.x/32) para Grafana y Prometheus"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "admin_cidr debe ser un bloque CIDR válido, por ejemplo 200.1.2.3/32."
  }
}

variable "vnet_cidr" {
  description = "Espacio de direcciones de la red virtual"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  description = "Rango de la subred donde vive la VM"
  type        = string
  default     = "10.10.1.0/24"
}
