resource "azurerm_linux_web_app" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = var.service_plan_id

  site_config {
    always_on = try(var.site_config.always_on, true)

    # Example of how to make application_stack configurable.
    # For simplicity in this base module, we are not forcing a specific stack,
    # but users can modify this module to add specific stacks (e.g., node, python, docker).
    # Or we can accept a variable for it.

    dynamic "application_stack" {
      for_each = var.application_stack != null ? [var.application_stack] : []
      content {
        docker_image_name   = try(application_stack.value.docker_image_name, null)
        docker_registry_url = try(application_stack.value.docker_registry_url, null)
        dotnet_version      = try(application_stack.value.dotnet_version, null)
        go_version          = try(application_stack.value.go_version, null)
        java_server         = try(application_stack.value.java_server, null)
        java_server_version = try(application_stack.value.java_server_version, null)
        java_version        = try(application_stack.value.java_version, null)
        node_version        = try(application_stack.value.node_version, null)
        php_version         = try(application_stack.value.php_version, null)
        python_version      = try(application_stack.value.python_version, null)
        ruby_version        = try(application_stack.value.ruby_version, null)
      }
    }
  }

  app_settings = var.app_settings

  tags = var.tags
}
