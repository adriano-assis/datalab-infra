locals {
  environment = "dev"

  tags = {
    workload    = var.workload
    environment = local.environment
    managed_by  = "terraform"
  }
}

module "naming" {
  source = "../../modules/naming"

  workload    = var.workload
  environment = local.environment
  instance    = var.instance
}

resource "azurerm_resource_group" "this" {
  name     = module.naming.resource_group
  location = var.location
  tags     = local.tags
}

module "storage" {
  source = "../../modules/storage"

  name                = module.naming.storage_account
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  containers          = ["bronze", "silver", "gold"]
  tags                = local.tags
}
