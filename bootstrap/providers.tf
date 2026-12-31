# A assinatura vem da variável de ambiente ARM_SUBSCRIPTION_ID.
provider "azurerm" {
  features {}
  storage_use_azuread = true
}
