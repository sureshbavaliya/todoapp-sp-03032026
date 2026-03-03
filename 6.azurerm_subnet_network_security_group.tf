resource "azurerm_subnet_network_security_group_association" "as" {

  depends_on = [
    azurerm_network_security_group.nsg,
    azurerm_subnet.subnet
  ]

  for_each = var.subnet_nsg_association

  subnet_id = azurerm_subnet.subnet[each.value.subnet_key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.value.nsg_key].id
}