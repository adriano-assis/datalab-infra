# Executado uma única vez, com state local, para criar o storage do state remoto.
data "azurerm_client_config" "current" {}

locals {
  tags = {
    workload    = "tfstate"
    environment = var.environment
    managed_by  = "terraform"
  }
}

module "naming" {
  source = "../modules/naming"

  workload    = "tfstate"
  environment = var.environment
  instance    = var.instance
}

resource "azurerm_resource_group" "this" {
  name     = module.naming.resource_group
  location = var.location
  tags     = local.tags
}

resource "azurerm_storage_account" "this" {
  name                = module.naming.storage_account
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location

  account_tier             = "Standard"
  account_replication_type = "LRS"

  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false

  blob_properties {
    versioning_enabled = true # permite recuperar um state anterior

    delete_retention_policy {
      days = 7
    }
  }

  tags = local.tags
}

resource "azurerm_storage_container" "this" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.this.id
  container_access_type = "private"
}

# Permite que quem executa o bootstrap leia e grave o state.
resource "azurerm_role_assignment" "state_writer" {
  scope                = azurerm_storage_account.this.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}
