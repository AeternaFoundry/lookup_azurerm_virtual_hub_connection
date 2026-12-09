data "azurerm_virtual_hub_connection" "virtual_hub_connection_lookup" {
  for_each = var.virtual_hub_connection_lookup

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  virtual_hub_name    = each.value.virtual_hub_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

