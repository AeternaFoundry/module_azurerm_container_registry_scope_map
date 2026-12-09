variable "container_registry_scope_maps" {
  description = <<EOT
Map of container_registry_scope_maps, attributes below
Required:
    - actions
    - container_registry_name
    - name
    - resource_group_name
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    actions                 = list(string)
    container_registry_name = string
    name                    = string
    resource_group_name     = string
    description             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        (can(regex("^[a-zA-Z0-9\\-]+$", v.name))) && (length(v.name) >= 5 && length(v.name) <= 49)
      )
    ])
    error_message = "all of: alpha numeric characters and hyphens only are allowed; must be between 5 and 49 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        v.description == null || (length(v.description) >= 1 && length(v.description) <= 256)
      )
    ])
    error_message = "must be between 1 and 256 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        (can(regex("^[a-zA-Z0-9]+$", v.container_registry_name))) && (length(v.container_registry_name) >= 5 && length(v.container_registry_name) <= 50)
      )
    ])
    error_message = "all of: alpha numeric characters only are allowed; must be between 5 and 50 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_scope_maps : (
        alltrue([for x in v.actions : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
}

