variable "mysql_flexible_server_firewall_rules" {
  description = <<EOT
Map of mysql_flexible_server_firewall_rules, attributes below
Required:
    - end_ip_address
    - name
    - resource_group_name
    - server_name
    - start_ip_address
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    end_ip_address      = string
    name                = string
    resource_group_name = string
    server_name         = string
    start_ip_address    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_firewall_rules : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_firewall_rules : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_firewall_rules : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_firewall_rules : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_firewall_rules : (
        (length(v.server_name) >= 3 && length(v.server_name) <= 63) && (can(regex("^[a-z0-9]([a-z0-9-]+[a-z0-9])?$", v.server_name)))
      )
    ])
    error_message = "all of: must be between 3 and 63 characters; must only contains numbers, lowercase characters and '-'"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

