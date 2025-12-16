variable "tenant_id" {
  description = "Tenant ID Kroschke"
  default     = "4d9921f7-8c75-4eb7-9029-7955ae89b568"
}

variable "subscriptions" {
  description = "Mapping Environment -> Subscription ID"
  type        = map(string)
}

variable "company" {
  description = "Name of the project"
  type        = string
  default     = "ckg"
}
variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "plat"
}

variable "workload_name" {
  description = "Name of the project"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "region" {
  description = "Azure region"
  type        = string
  default     = "weu"
}

variable "environment" {
  type = string
}