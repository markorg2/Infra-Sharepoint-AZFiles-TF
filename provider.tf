provider "azurerm" {
  features {
  }
  resource_provider_registrations = "none"
  subscription_id                 = "d4a496c2-9fc7-4c21-b651-26c4493ac13a"
  environment                     = "public"
  use_msi                         = false
  use_cli                         = true
  use_oidc                        = false
}
