variable "name" {
  description = "The name of the web app."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The location of the web app."
  type        = string
}

variable "service_plan_id" {
  description = "The ID of the App Service Plan."
  type        = string
}

variable "site_config" {
  description = "Configuration for the site."
  type        = map(any)
  default     = {}
}

variable "application_stack" {
  description = "Configuration for the application stack (e.g. docker_image, node_version)."
  type        = map(string)
  default     = null
}

variable "app_settings" {
  description = "App settings for the web app."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags for the web app."
  type        = map(string)
  default     = {}
}
