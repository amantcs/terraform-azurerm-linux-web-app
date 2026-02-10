provider "azurerm" {
  features {}
}

data "azurerm_resource_group" "example" {
  name = var.resource_group_name
}

data "azurerm_service_plan" "example" {
  name                = var.service_plan_name
  resource_group_name = data.azurerm_resource_group.example.name
}

module "linux_web_app" {
  source = "../../modules/linux-web-app"

  name                = "example-linux-web-app"
  resource_group_name = data.azurerm_resource_group.example.name
  location            = data.azurerm_resource_group.example.location
  service_plan_id     = data.azurerm_service_plan.example.id

  site_config = {
    always_on = true
  }

  application_stack = {
    python_version = "3.9"
  }

  app_settings = {
    "SOME_KEY" = "some_value"
  }
}
