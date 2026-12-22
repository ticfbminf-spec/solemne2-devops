terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

# La autenticación se hace con la sesión de Azure CLI (az login).
# El ID de suscripción se entrega por la variable de entorno ARM_SUBSCRIPTION_ID,
# así no queda escrito en ningún archivo del repositorio.
provider "azurerm" {
  features {}
}
