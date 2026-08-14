# NSG creation
resource "azurerm_network_security_group" "nsg1" {
  name                = "{azurerm_resource_group.rg1.name}-nsg1"
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  tags = {
    environment = "Development"
  }
}

# NSg rules creation
resource "azurerm_network_security_rule" "nsg_rule1_allow_all_inbound" {
  name                        = "Allow-all-inbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.rg1.name
  network_security_group_name = azurerm_network_security_group.nsg1.name
}


