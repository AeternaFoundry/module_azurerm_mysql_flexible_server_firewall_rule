resource "azurerm_mysql_flexible_server_firewall_rule" "mysql_flexible_server_firewall_rules" {
  for_each = var.mysql_flexible_server_firewall_rules

  end_ip_address      = each.value.end_ip_address
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  server_name         = each.value.server_name
  start_ip_address    = each.value.start_ip_address

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

