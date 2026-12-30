# Os valores devem ser iguais aos outputs do bootstrap.
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-dev-brs-001"
    storage_account_name = "sttfstatedevbrs001"
    container_name       = "tfstate"
    key                  = "datalab/dev.tfstate"
    use_azuread_auth     = true
  }
}
