variable "network_manager_connectivity_configuration_lookup" {
  description = <<EOT
Map of network_manager_connectivity_configuration_lookup, attributes below
Required:
    - name
    - network_manager_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name               = string
    network_manager_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_connectivity_configuration_lookup : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

