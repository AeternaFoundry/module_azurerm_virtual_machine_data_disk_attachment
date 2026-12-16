variable "virtual_machine_data_disk_attachments" {
  description = <<EOT
Map of virtual_machine_data_disk_attachments, attributes below
Required:
    - caching
    - lun
    - managed_disk_id
    - virtual_machine_id
Optional:
    - create_option
    - write_accelerator_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    caching                   = string
    lun                       = number
    managed_disk_id           = string
    virtual_machine_id        = string
    create_option             = optional(string)
    write_accelerator_enabled = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_data_disk_attachments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_disk_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_data_disk_attachments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_data_disk_attachments : (
        v.lun >= 0
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_data_disk_attachments : (
        contains(["None", "ReadOnly", "ReadWrite"], v.caching)
      )
    ])
    error_message = "must be one of: \"None\", \"ReadOnly\", \"ReadWrite\""
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_data_disk_attachments : (
        v.create_option == null || (contains(["Attach", "Empty"], v.create_option))
      )
    ])
    error_message = "must be one of: \"Attach\", \"Empty\""
  }
}

