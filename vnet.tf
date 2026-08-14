resource "azurerm_virtual_network" "Vnet1" {
  name                = "${azurerm_resource_group.rg1.name}-vnet1"
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name
  address_space       = var.vnet1_address_space_list

  tags = {
    environment = var.environment
    owner       = var.owner
  }
}


# subnetes created in Vnet1
resource "azurerm_subnet" "vnet1_subnet1" {
  name                 = "${azurerm_virtual_network.Vnet1.name}-subnet1"
  resource_group_name  = azurerm_resource_group.rg1.name    #Implicitly using the resource group name
  virtual_network_name = azurerm_virtual_network.Vnet1.name # Implicitly using the virtual network name
  address_prefixes     = var.vnet1_subnet1_cidr_block
}

resource "azurerm_subnet" "vnet1_subnet2" {
  name                 = "${azurerm_virtual_network.Vnet1.name}-subnet2"
  resource_group_name  = azurerm_resource_group.rg1.name    #Implicitly using the resource group name
  virtual_network_name = azurerm_virtual_network.Vnet1.name # Implicitly using the virtual network name
  address_prefixes     = var.vnet1_subnet2_cidr_block
}


resource "azurerm_subnet" "vnet1_subnet3" {
  name                 = "${azurerm_virtual_network.Vnet1.name}-subnet3"
  resource_group_name  = azurerm_resource_group.rg1.name    #Implicitly using the resource group name
  virtual_network_name = azurerm_virtual_network.Vnet1.name # Implicitly using the virtual network name
  address_prefixes     = var.vnet1_subnet3_cidr_block
} 