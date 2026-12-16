variable "logic_app_trigger_customs" {
  description = <<EOT
Map of logic_app_trigger_customs, attributes below
Required:
    - body
    - logic_app_id
    - name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    body         = string
    logic_app_id = string
    name         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_trigger_customs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.logic_app_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_trigger_customs : (
        can(jsondecode(v.body))
      )
    ])
    error_message = "must be valid JSON"
  }
}

