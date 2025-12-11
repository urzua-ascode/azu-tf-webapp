resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "random_id" "app_suffix" {
  byte_length = 4
}

# App Service Plan (Linux)
resource "azurerm_service_plan" "asp" {
  name                = var.app_service_plan_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = "F1" # Free tier for learning
}

# Web App
resource "azurerm_linux_web_app" "app" {
  name                = "app-lab-${random_id.app_suffix.hex}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_service_plan.asp.location
  service_plan_id     = azurerm_service_plan.asp.id

  site_config {
    application_stack {
        node_version = "18-lts"
    }
  }
}

# App Service Source Control (Optional: Deploy sample code)
# resource "azurerm_app_service_source_control" "example" {
#   app_id   = azurerm_linux_web_app.app.id
#   repo_url = "https://github.com/Azure-Samples/nodejs-docs-hello-world"
#   branch   = "master"
# }
