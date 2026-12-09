variable "virtual_hub_connection_lookup" {
  description = <<EOT
Map of virtual_hub_connection_lookup, attributes below
Required:
    - name
    - resource_group_name
    - virtual_hub_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    virtual_hub_name    = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_connection_lookup : (
        can(regex("^[\\da-zA-Z][-_.\\da-zA-Z]{0,78}[_\\da-zA-Z]$", v.name))
      )
    ])
    error_message = "must be between 1 and 80 characters and begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods, or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_connection_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_connection_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_connection_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_connection_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_connection_lookup : (
        can(regex("^.{1,256}$", v.virtual_hub_name))
      )
    ])
    error_message = "must be between 1 and 256 characters in length"
  }
}

