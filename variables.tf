variable "name" {
  description = "Name of the Azure Resource Group."
  type        = string

  validation {
    condition     = length(var.name) > 0 && length(var.name) <= 90
    error_message = "Resource group name must be between 1 and 90 characters."
  }
}

variable "location" {
  description = "Azure region in which the resource group is created (e.g. westeurope)."
  type        = string
}

variable "tags" {
  description = "Map of tags to assign to the resource group."
  type        = map(string)
  default     = {}
}
