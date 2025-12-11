variable "location" {
  description = "The Azure Region"
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
  default     = "rg-webapp-lab"
}

variable "app_service_plan_name" {
    type = string
    default = "asp-linux-lab"
}
