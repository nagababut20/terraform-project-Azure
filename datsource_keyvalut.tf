data "azurerm_key_vault" "azureb50kv" {
provider = azurerm.prod
  name                = "azureb50kv"
  resource_group_name = "COMMON-RG"
}