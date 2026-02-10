output "web_app_url" {
  description = "The URL of the created Web App."
  value       = "https://${module.linux_web_app.default_hostname}"
}
