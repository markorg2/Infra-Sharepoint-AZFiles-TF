resource "azurerm_resource_group" "res-0" {
  location = "eastus2"
  name     = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
}
/*
resource "azurerm_active_directory_domain_service" "res-1" {
  domain_configuration_type = "FullySynced"
  domain_name               = "peers.com.br"
  location                  = "eastus2"
  name                      = "peers.com.br"
  resource_group_name       = "azu-rg-AzureFiles-SD-PRD"
  sku                       = "Standard"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  initial_replica_set {
    subnet_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Network/virtualNetworks/azu-vnet-azurefiles-SD-PRD/subnets/aadds-subnet-01"
  }
  depends_on = [
    azurerm_resource_group.res-0
    # One of azurerm_subnet.res-26,azurerm_subnet_network_security_group_association.res-27 (can't auto-resolve as their ids are identical)
  ]
}*/
resource "azurerm_lb" "res-2" {
  location            = "eastus2"
  name                = "aadds-89ef12a2ec004ac58714d903fd78e321-lb"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  frontend_ip_configuration {
    name = "YU8QVUKWGLFGKE9Fe"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
resource "azurerm_lb_backend_address_pool" "res-3" {
  loadbalancer_id = azurerm_lb.res-2.id
  name            = "YU8QVUKWGLFGKE9Be"
}
resource "azurerm_lb_nat_rule" "res-4" {
  backend_port                   = 5986
  frontend_ip_configuration_name = "YU8QVUKWGLFGKE9Fe"
  frontend_port                  = 5986
  idle_timeout_in_minutes        = 15
  loadbalancer_id                = azurerm_lb.res-2.id
  name                           = "QAGA03XVE2395UJPsh"
  protocol                       = "Tcp"
  resource_group_name            = "azu-rg-AzureFiles-SD-PRD"
}
resource "azurerm_lb_nat_rule" "res-5" {
  backend_port                   = 5986
  frontend_ip_configuration_name = "YU8QVUKWGLFGKE9Fe"
  frontend_port                  = 5987
  idle_timeout_in_minutes        = 15
  loadbalancer_id                = azurerm_lb.res-2.id
  name                           = "X73TIIF9YHQF0DVPsh"
  protocol                       = "Tcp"
  resource_group_name            = "azu-rg-AzureFiles-SD-PRD"
}
resource "azurerm_network_interface" "res-6" {
  dns_servers         = ["10.0.2.4", "10.0.2.5"]
  location            = "eastus2"
  name                = "aadds-0639564955544be1a3fc5c1b97997831-nic"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  ip_configuration {
    name                          = "QAGA03XVE2395UJIpcfg"
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Network/virtualNetworks/azu-vnet-azurefiles-SD-PRD/subnets/aadds-subnet-01"
  }
  depends_on = [
    azurerm_resource_group.res-0
    # One of azurerm_subnet.res-26,azurerm_subnet_network_security_group_association.res-27 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_network_interface_backend_address_pool_association" "res-7" {
  backend_address_pool_id = azurerm_lb_backend_address_pool.res-3.id
  ip_configuration_name   = "QAGA03XVE2395UJIpcfg"
  network_interface_id    = azurerm_network_interface.res-6.id
}
resource "azurerm_network_interface_nat_rule_association" "res-8" {
  ip_configuration_name = "QAGA03XVE2395UJIpcfg"
  nat_rule_id           = azurerm_lb_nat_rule.res-4.id
  network_interface_id  = azurerm_network_interface.res-6.id
}
resource "azurerm_network_interface" "res-9" {
  dns_servers         = ["10.0.2.4", "10.0.2.5"]
  location            = "eastus2"
  name                = "aadds-cc8deb834f144968b07c94da3fd890a5-nic"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  ip_configuration {
    name                          = "X73TIIF9YHQF0DVIpcfg"
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Network/virtualNetworks/azu-vnet-azurefiles-SD-PRD/subnets/aadds-subnet-01"
  }
  depends_on = [
    azurerm_resource_group.res-0
    # One of azurerm_subnet.res-26,azurerm_subnet_network_security_group_association.res-27 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_network_interface_backend_address_pool_association" "res-10" {
  backend_address_pool_id = azurerm_lb_backend_address_pool.res-3.id
  ip_configuration_name   = "X73TIIF9YHQF0DVIpcfg"
  network_interface_id    = azurerm_network_interface.res-9.id
}
resource "azurerm_network_interface_nat_rule_association" "res-11" {
  ip_configuration_name = "X73TIIF9YHQF0DVIpcfg"
  nat_rule_id           = azurerm_lb_nat_rule.res-5.id
  network_interface_id  = azurerm_network_interface.res-9.id
}
resource "azurerm_network_security_group" "res-12" {
  location            = "eastus2"
  name                = "NSG-AzureFiles-SD"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
resource "azurerm_network_security_rule" "res-13" {
  access                      = "Allow"
  destination_address_prefix  = "*"
  destination_port_range      = "445"
  direction                   = "Inbound"
  name                        = "Allow-VPN-P2S-to-Azure-Files"
  network_security_group_name = "NSG-AzureFiles-SD"
  priority                    = 100
  protocol                    = "Tcp"
  resource_group_name         = "azu-rg-AzureFiles-SD-PRD"
  source_address_prefix       = "172.16.1.0/24"
  source_port_range           = "*"
  depends_on = [
    azurerm_network_security_group.res-12
  ]
}
resource "azurerm_network_security_group" "res-14" {
  location            = "eastus2"
  name                = "aadds-nsg"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
resource "azurerm_network_security_rule" "res-15" {
  access                      = "Allow"
  destination_address_prefix  = "*"
  destination_port_range      = "5986"
  direction                   = "Inbound"
  name                        = "AllowPSRemoting"
  network_security_group_name = "aadds-nsg"
  priority                    = 301
  protocol                    = "Tcp"
  resource_group_name         = "azu-rg-AzureFiles-SD-PRD"
  source_address_prefix       = "AzureActiveDirectoryDomainServices"
  source_port_range           = "*"
  depends_on = [
    azurerm_network_security_group.res-14
  ]
}
resource "azurerm_network_security_rule" "res-16" {
  access                      = "Allow"
  destination_address_prefix  = "*"
  destination_port_range      = "3389"
  direction                   = "Inbound"
  name                        = "AllowRD"
  network_security_group_name = "aadds-nsg"
  priority                    = 201
  protocol                    = "Tcp"
  resource_group_name         = "azu-rg-AzureFiles-SD-PRD"
  source_address_prefix       = "CorpNetSaw"
  source_port_range           = "*"
  depends_on = [
    azurerm_network_security_group.res-14
  ]
}
resource "azurerm_private_dns_zone" "res-17" {
  name                = "privatelink.file.core.windows.net"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
/*
resource "azurerm_private_dns_zone_virtual_network_link" "res-18" {
  name                  = "azu-vnlink-vnet-azurefiles-SD"
  private_dns_zone_name = "privatelink.file.core.windows.net"
  registration_enabled  = true
  resource_group_name   = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24/7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  virtual_network_id = azurerm_virtual_network.res-23.id
  depends_on = [
    azurerm_private_dns_zone.res-17
  ]
}*/
resource "azurerm_private_endpoint" "res-19" {
  location            = "eastus2"
  name                = "azu-pe-azurefiles-SD-PRD"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  subnet_id           = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Network/virtualNetworks/azu-vnet-azurefiles-SD-PRD/subnets/subnet-privateendpoints"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  private_service_connection {
    is_manual_connection           = false
    name                           = "azu-pe-azurefiles-SD-PRD-connection"
    private_connection_resource_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
    subresource_names              = ["file"]
  }
  depends_on = [
    azurerm_resource_group.res-0
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
    # One of azurerm_subnet.res-28,azurerm_subnet_network_security_group_association.res-29 (can't auto-resolve as their ids are identical)
  ]
}
/*
resource "azurerm_public_ip" "res-20" {
  allocation_method   = "Static"
  domain_name_label   = "cust-p-e-e-r-s-0-c-o-m-0-b-89ef12a2-ec00-4ac5-8714-d903fd78e321"
  location            = "eastus2"
  name                = "aadds-89ef12a2ec004ac58714d903fd78e321-pip"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}*/
/*
resource "azurerm_public_ip" "res-21" {
  allocation_method   = "Static"
  domain_name_label   = "peers-azurefiles-sd"
  location            = "eastus2"
  name                = "azu-pip-vpngtw-azurefiles-SD"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  zones = ["1", "2", "3"]
  depends_on = [
    azurerm_resource_group.res-0
  ]
}*/
/*
resource "azurerm_virtual_network_gateway" "res-22" {
  location            = "eastus2"
  name                = "azu-vpngtw1-azurefiles-SD"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  sku                 = "VpnGw1AZ"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  type = "Vpn"
  custom_route {
    address_prefixes = ["172.16.100.0/24"]
  }
  ip_configuration {
    name                 = "default"
    public_ip_address_id = azurerm_public_ip.res-21.id
    subnet_id            = azurerm_subnet.res-24.id
  }
  vpn_client_configuration {
    aad_audience  = "41b23e61-6c1e-4545-b367-cd054e0ed4b4"
    aad_issuer    = "https://sts.windows.net/b9e68103-376a-402b-87f6-a3b10658e7c4/"
    aad_tenant    = "https://login.microsoftonline.com/b9e68103-376a-402b-87f6-a3b10658e7c4/"
    address_space = ["172.30.0.0/24"]
  }
}*/
/*
resource "azurerm_virtual_network" "res-23" {
  address_space       = ["10.0.0.0/16"]
  location            = "eastus2"
  name                = "azu-vnet-azurefiles-SD-PRD"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    EndOfLife     = "n/a"
    Environment   = "PRD"
    Project       = "Service Desk"
    ResourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}*/
/*
resource "azurerm_subnet" "res-24" {
  address_prefixes     = ["10.0.255.0/27"]
  name                 = "GatewaySubnet"
  resource_group_name  = "azu-rg-AzureFiles-SD-PRD"
  virtual_network_name = "azu-vnet-azurefiles-SD-PRD"
  depends_on = [
    azurerm_virtual_network.res-23
  ]
}*/
/*
resource "azurerm_subnet" "res-25" {
  address_prefixes     = ["10.0.0.0/24"]
  name                 = "aadds-subnet"
  resource_group_name  = "azu-rg-AzureFiles-SD-PRD"
  virtual_network_name = "azu-vnet-azurefiles-SD-PRD"
  depends_on = [
    azurerm_virtual_network.res-23
  ]
}*/
/*resource "azurerm_subnet" "res-26" {
  address_prefixes     = ["10.0.2.0/24"]
  name                 = "aadds-subnet-01"
  resource_group_name  = "azu-rg-AzureFiles-SD-PRD"
  virtual_network_name = "azu-vnet-azurefiles-SD-PRD"
  depends_on = [
    azurerm_virtual_network.res-23
  ]
}*/
/*
resource "azurerm_subnet_network_security_group_association" "res-27" {
  network_security_group_id = azurerm_network_security_group.res-14.id
  subnet_id                 = azurerm_subnet.res-26.id
}*/
/*
resource "azurerm_subnet" "res-28" {
  address_prefixes     = ["10.0.1.0/24"]
  name                 = "subnet-privateendpoints"
  resource_group_name  = "azu-rg-AzureFiles-SD-PRD"
  virtual_network_name = "azu-vnet-azurefiles-SD-PRD"
  depends_on = [
    azurerm_virtual_network.res-23
  ]
}*/
/*
resource "azurerm_subnet_network_security_group_association" "res-29" {
  network_security_group_id = azurerm_network_security_group.res-12.id
  subnet_id                 = azurerm_subnet.res-28.id
} */
resource "azurerm_recovery_services_vault" "res-30" {
  location            = "eastus2"
  name                = "vault-mhp06fpt"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  sku                 = "RS0"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
resource "azurerm_backup_policy_file_share" "res-31" {
  name                = "DailyPolicy-mhp06fwv"
  recovery_vault_name = "vault-mhp06fpt"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  backup {
    frequency = "Daily"
    time      = "19:30"
  }
  retention_daily {
    count = 30
  }
  depends_on = [
    azurerm_recovery_services_vault.res-30
  ]
}
resource "azurerm_backup_policy_vm" "res-32" {
  name                = "DefaultPolicy"
  recovery_vault_name = "vault-mhp06fpt"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  backup {
    frequency = "Daily"
    time      = "01:00"
  }
  retention_daily {
    count = 30
  }
  depends_on = [
    azurerm_recovery_services_vault.res-30
  ]
}
resource "azurerm_backup_policy_vm" "res-33" {
  name                = "EnhancedPolicy"
  policy_type         = "V2"
  recovery_vault_name = "vault-mhp06fpt"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  backup {
    frequency     = "Hourly"
    hour_duration = 12
    hour_interval = 4
    time          = "08:00"
  }
  retention_daily {
    count = 30
  }
  depends_on = [
    azurerm_recovery_services_vault.res-30
  ]
}
resource "azurerm_backup_policy_vm_workload" "res-34" {
  name                = "HourlyLogBackup"
  recovery_vault_name = "vault-mhp06fpt"
  resource_group_name = "azu-rg-AzureFiles-SD-PRD"
  workload_type       = "SQLDataBase"
  protection_policy {
    policy_type = "Log"
    backup {
      frequency_in_minutes = 60
    }
    simple_retention {
      count = 30
    }
  }
  protection_policy {
    policy_type = "Full"
    backup {
      frequency = "Daily"
      time      = "01:00"
    }
    retention_daily {
      count = 30
    }
  }
  settings {
    time_zone = "UTC"
  }
  depends_on = [
    azurerm_recovery_services_vault.res-30
  ]
}
resource "azurerm_storage_account" "res-37" {
  account_replication_type        = "ZRS"
  account_tier                    = "Standard"
  allow_nested_items_to_be_public = false
  location                        = "eastus2"
  name                            = "storage1azfiles"
  public_network_access_enabled   = false
  resource_group_name             = "azu-rg-AzureFiles-SD-PRD"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  lifecycle {
    ignore_changes = [ azure_files_authentication ]
   }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
resource "azurerm_storage_container" "res-39" {
  name               = "insights-logs-gatewaydiagnosticlog"
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_container" "res-40" {
  name               = "insights-logs-ikediagnosticlog"
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_container" "res-41" {
  name               = "insights-logs-p2sdiagnosticlog"
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_container" "res-42" {
  name               = "insights-logs-routediagnosticlog"
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_share" "res-44" {
  name               = "azu-fileshare-azfiles-hdd1"
  quota              = 100
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_share" "res-45" {
  name               = "azu-fs-hdd-bo-servdesk"
  quota              = 102400
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_share" "res-46" {
  name               = "dados-sharepoint-2025"
  quota              = 105
  storage_account_id = "/subscriptions/d4a496c2-9fc7-4c21-b651-26c4493ac13a/resourceGroups/azu-rg-AzureFiles-SD-PRD/providers/Microsoft.Storage/storageAccounts/storage1azfiles"
  depends_on = [
    # One of azurerm_storage_account.res-37,azurerm_storage_account_queue_properties.res-48 (can't auto-resolve as their ids are identical)
  ]
}
resource "azurerm_storage_account_queue_properties" "res-48" {
  storage_account_id = azurerm_storage_account.res-37.id
  hour_metrics {
    version = "1.0"
  }
  logging {
    delete  = false
    read    = false
    version = "1.0"
    write   = false
  }
  minute_metrics {
    version = "1.0"
  }
}
resource "azurerm_private_dns_a_record" "res-50" {
  name                = "qaga03xve2395uj"
  records             = ["10.0.2.4"]
  resource_group_name = "azu-rg-azurefiles-sd-prd"
  ttl                 = 10
  zone_name           = "privatelink.file.core.windows.net"
  depends_on = [
    azurerm_private_dns_zone.res-17
  ]
}
resource "azurerm_private_dns_a_record" "res-51" {
  name                = "storage1azfiles"
  records             = ["10.0.1.4"]
  resource_group_name = "azu-rg-azurefiles-sd-prd"
  ttl                 = 3600
  zone_name           = "privatelink.file.core.windows.net"
  depends_on = [
    azurerm_private_dns_zone.res-17
  ]
}
resource "azurerm_private_dns_a_record" "res-52" {
  name                = "vpngw000000"
  records             = ["10.0.255.5"]
  resource_group_name = "azu-rg-azurefiles-sd-prd"
  ttl                 = 10
  zone_name           = "privatelink.file.core.windows.net"
  depends_on = [
    azurerm_private_dns_zone.res-17
  ]
}
resource "azurerm_private_dns_a_record" "res-53" {
  name                = "vpngw000001"
  records             = ["10.0.255.4"]
  resource_group_name = "azu-rg-azurefiles-sd-prd"
  ttl                 = 10
  zone_name           = "privatelink.file.core.windows.net"
  depends_on = [
    azurerm_private_dns_zone.res-17
  ]
}
resource "azurerm_private_dns_a_record" "res-54" {
  name                = "x73tiif9yhqf0dv"
  records             = ["10.0.2.5"]
  resource_group_name = "azu-rg-azurefiles-sd-prd"
  ttl                 = 10
  zone_name           = "privatelink.file.core.windows.net"
  depends_on = [
    azurerm_private_dns_zone.res-17
  ]
}
resource "azurerm_log_analytics_workspace" "res-56" {
  location            = "eastus2"
  name                = "azu-logsworkspace-azurefiles-prd"
  resource_group_name = "azu-rg-azurefiles-sd-prd"
  tags = {
    BusinessArea  = "Digital"
    Creator       = "marcos.munck@peers.com.br"
    Customer      = "Service Desk"
    Description   = "Azure Files - armazenamento alternativo ao Sharepoint - Testes"
    Environment   = "PRD"
    Project       = "Service Desk"
    Type          = "RG"
    Uptime        = "24x7"
    endOfLife     = "n/a"
    resourceOwner = "marcos.munck@peers.com.br"
  }
  depends_on = [
    azurerm_resource_group.res-0
  ]
}
resource "azurerm_log_analytics_saved_search" "res-57" {
  category                   = "General Exploration"
  display_name               = "All Computers with their most recent data"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_General|AlphabeticallySortedComputers"
  query                      = "search not(ObjectName == \"Advisor Metrics\" or ObjectName == \"ManagedSpace\") | summarize AggregatedValue = max(TimeGenerated) by Computer | limit 500000 | sort by Computer asc\r\n// Oql: NOT(ObjectName=\"Advisor Metrics\" OR ObjectName=ManagedSpace) | measure max(TimeGenerated) by Computer | top 500000 | Sort Computer // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-58" {
  category                   = "General Exploration"
  display_name               = "Stale Computers (data older than 24 hours)"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_General|StaleComputers"
  query                      = "search not(ObjectName == \"Advisor Metrics\" or ObjectName == \"ManagedSpace\") | summarize lastdata = max(TimeGenerated) by Computer | limit 500000 | where lastdata < ago(24h)\r\n// Oql: NOT(ObjectName=\"Advisor Metrics\" OR ObjectName=ManagedSpace) | measure max(TimeGenerated) as lastdata by Computer | top 500000 | where lastdata < NOW-24HOURS // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-59" {
  category                   = "General Exploration"
  display_name               = "Which Management Group is generating the most data points?"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_General|dataPointsPerManagementGroup"
  query                      = "search * | summarize AggregatedValue = count() by ManagementGroupName\r\n// Oql: * | Measure count() by ManagementGroupName // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-60" {
  category                   = "General Exploration"
  display_name               = "Distribution of data Types"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_General|dataTypeDistribution"
  query                      = "search * | extend Type = $table | summarize AggregatedValue = count() by Type\r\n// Oql: * | Measure count() by Type // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-61" {
  category                   = "Log Management"
  display_name               = "All Events"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AllEvents"
  query                      = "Event | sort by TimeGenerated desc\r\n// Oql: Type=Event // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-62" {
  category                   = "Log Management"
  display_name               = "All Syslogs"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AllSyslog"
  query                      = "Syslog | sort by TimeGenerated desc\r\n// Oql: Type=Syslog // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-63" {
  category                   = "Log Management"
  display_name               = "All Syslog Records grouped by Facility"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AllSyslogByFacility"
  query                      = "Syslog | summarize AggregatedValue = count() by Facility\r\n// Oql: Type=Syslog | Measure count() by Facility // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-64" {
  category                   = "Log Management"
  display_name               = "All Syslog Records grouped by ProcessName"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AllSyslogByProcessName"
  query                      = "Syslog | summarize AggregatedValue = count() by ProcessName\r\n// Oql: Type=Syslog | Measure count() by ProcessName // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-65" {
  category                   = "Log Management"
  display_name               = "All Syslog Records with Errors"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AllSyslogsWithErrors"
  query                      = "Syslog | where SeverityLevel == \"error\" | sort by TimeGenerated desc\r\n// Oql: Type=Syslog SeverityLevel=error // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-66" {
  category                   = "Log Management"
  display_name               = "Average HTTP Request time by Client IP Address"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AverageHTTPRequestTimeByClientIPAddress"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = avg(TimeTaken) by cIP\r\n// Oql: Type=W3CIISLog | Measure Avg(TimeTaken) by cIP // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-67" {
  category                   = "Log Management"
  display_name               = "Average HTTP Request time by HTTP Method"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|AverageHTTPRequestTimeHTTPMethod"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = avg(TimeTaken) by csMethod\r\n// Oql: Type=W3CIISLog | Measure Avg(TimeTaken) by csMethod // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-68" {
  category                   = "Log Management"
  display_name               = "Count of IIS Log Entries by Client IP Address"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountIISLogEntriesClientIPAddress"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by cIP\r\n// Oql: Type=W3CIISLog | Measure count() by cIP // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-69" {
  category                   = "Log Management"
  display_name               = "Count of IIS Log Entries by HTTP Request Method"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountIISLogEntriesHTTPRequestMethod"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by csMethod\r\n// Oql: Type=W3CIISLog | Measure count() by csMethod // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-70" {
  category                   = "Log Management"
  display_name               = "Count of IIS Log Entries by HTTP User Agent"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountIISLogEntriesHTTPUserAgent"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by csUserAgent\r\n// Oql: Type=W3CIISLog | Measure count() by csUserAgent // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-71" {
  category                   = "Log Management"
  display_name               = "Count of IIS Log Entries by Host requested by client"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountOfIISLogEntriesByHostRequestedByClient"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by csHost\r\n// Oql: Type=W3CIISLog | Measure count() by csHost // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-72" {
  category                   = "Log Management"
  display_name               = "Count of IIS Log Entries by URL for the host \"www.contoso.com\" (replace with your own)"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountOfIISLogEntriesByURLForHost"
  query                      = "search csHost == \"www.contoso.com\" | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by csUriStem\r\n// Oql: Type=W3CIISLog csHost=\"www.contoso.com\" | Measure count() by csUriStem // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-73" {
  category                   = "Log Management"
  display_name               = "Count of IIS Log Entries by URL requested by client (without query strings)"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountOfIISLogEntriesByURLRequestedByClient"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by csUriStem\r\n// Oql: Type=W3CIISLog | Measure count() by csUriStem // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-74" {
  category                   = "Log Management"
  display_name               = "Count of Events with level \"Warning\" grouped by Event ID"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|CountOfWarningEvents"
  query                      = "Event | where EventLevelName == \"warning\" | summarize AggregatedValue = count() by EventID\r\n// Oql: Type=Event EventLevelName=warning | Measure count() by EventID // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-75" {
  category                   = "Log Management"
  display_name               = "Shows breakdown of response codes"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|DisplayBreakdownRespondCodes"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by scStatus\r\n// Oql: Type=W3CIISLog | Measure count() by scStatus // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-76" {
  category                   = "Log Management"
  display_name               = "Count of Events grouped by Event Log"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|EventsByEventLog"
  query                      = "Event | summarize AggregatedValue = count() by EventLog\r\n// Oql: Type=Event | Measure count() by EventLog // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-77" {
  category                   = "Log Management"
  display_name               = "Count of Events grouped by Event Source"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|EventsByEventSource"
  query                      = "Event | summarize AggregatedValue = count() by Source\r\n// Oql: Type=Event | Measure count() by Source // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-78" {
  category                   = "Log Management"
  display_name               = "Count of Events grouped by Event ID"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|EventsByEventsID"
  query                      = "Event | summarize AggregatedValue = count() by EventID\r\n// Oql: Type=Event | Measure count() by EventID // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-79" {
  category                   = "Log Management"
  display_name               = "Events in the Operations Manager Event Log whose Event ID is in the range between 2000 and 3000"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|EventsInOMBetween2000to3000"
  query                      = "Event | where EventLog == \"Operations Manager\" and EventID >= 2000 and EventID <= 3000 | sort by TimeGenerated desc\r\n// Oql: Type=Event EventLog=\"Operations Manager\" EventID:[2000..3000] // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-80" {
  category                   = "Log Management"
  display_name               = "Count of Events containing the word \"started\" grouped by EventID"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|EventsWithStartedinEventID"
  query                      = "search in (Event) \"started\" | summarize AggregatedValue = count() by EventID\r\n// Oql: Type=Event \"started\" | Measure count() by EventID // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-81" {
  category                   = "Log Management"
  display_name               = "Find the maximum time taken for each page"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|FindMaximumTimeTakenForEachPage"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = max(TimeTaken) by csUriStem\r\n// Oql: Type=W3CIISLog | Measure Max(TimeTaken) by csUriStem // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-82" {
  category                   = "Log Management"
  display_name               = "IIS Log Entries for a specific client IP Address (replace with your own)"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|IISLogEntriesForClientIP"
  query                      = "search cIP == \"192.168.0.1\" | extend Type = $table | where Type == W3CIISLog | sort by TimeGenerated desc | project csUriStem, scBytes, csBytes, TimeTaken, scStatus\r\n// Oql: Type=W3CIISLog cIP=\"192.168.0.1\" | Select csUriStem,scBytes,csBytes,TimeTaken,scStatus // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-83" {
  category                   = "Log Management"
  display_name               = "All IIS Log Entries"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|ListAllIISLogEntries"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | sort by TimeGenerated desc\r\n// Oql: Type=W3CIISLog // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-84" {
  category                   = "Log Management"
  display_name               = "How many connections to Operations Manager's SDK service by day"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|NoOfConnectionsToOMSDKService"
  query                      = "Event | where EventID == 26328 and EventLog == \"Operations Manager\" | summarize AggregatedValue = count() by bin(TimeGenerated, 1d) | sort by TimeGenerated desc\r\n// Oql: Type=Event EventID=26328 EventLog=\"Operations Manager\" | Measure count() interval 1DAY // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-85" {
  category                   = "Log Management"
  display_name               = "When did my servers initiate restart?"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|ServerRestartTime"
  query                      = "search in (Event) \"shutdown\" and EventLog == \"System\" and Source == \"User32\" and EventID == 1074 | sort by TimeGenerated desc | project TimeGenerated, Computer\r\n// Oql: shutdown Type=Event EventLog=System Source=User32 EventID=1074 | Select TimeGenerated,Computer // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-86" {
  category                   = "Log Management"
  display_name               = "Shows which pages people are getting a 404 for"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|Show404PagesList"
  query                      = "search scStatus == 404 | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by csUriStem\r\n// Oql: Type=W3CIISLog scStatus=404 | Measure count() by csUriStem // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-87" {
  category                   = "Log Management"
  display_name               = "Shows servers that are throwing internal server error"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|ShowServersThrowingInternalServerError"
  query                      = "search scStatus == 500 | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = count() by sComputerName\r\n// Oql: Type=W3CIISLog scStatus=500 | Measure count() by sComputerName // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-88" {
  category                   = "Log Management"
  display_name               = "Total Bytes received by each Azure Role Instance"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|TotalBytesReceivedByEachAzureRoleInstance"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = sum(csBytes) by RoleInstance\r\n// Oql: Type=W3CIISLog | Measure Sum(csBytes) by RoleInstance // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-89" {
  category                   = "Log Management"
  display_name               = "Total Bytes received by each IIS Computer"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|TotalBytesReceivedByEachIISComputer"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = sum(csBytes) by Computer | limit 500000\r\n// Oql: Type=W3CIISLog | Measure Sum(csBytes) by Computer | top 500000 // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-90" {
  category                   = "Log Management"
  display_name               = "Total Bytes responded back to clients by Client IP Address"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|TotalBytesRespondedToClientsByClientIPAddress"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = sum(scBytes) by cIP\r\n// Oql: Type=W3CIISLog | Measure Sum(scBytes) by cIP // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-91" {
  category                   = "Log Management"
  display_name               = "Total Bytes responded back to clients by each IIS ServerIP Address"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|TotalBytesRespondedToClientsByEachIISServerIPAddress"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = sum(scBytes) by sIP\r\n// Oql: Type=W3CIISLog | Measure Sum(scBytes) by sIP // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-92" {
  category                   = "Log Management"
  display_name               = "Total Bytes sent by Client IP Address"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|TotalBytesSentByClientIPAddress"
  query                      = "search * | extend Type = $table | where Type == W3CIISLog | summarize AggregatedValue = sum(csBytes) by cIP\r\n// Oql: Type=W3CIISLog | Measure Sum(csBytes) by cIP // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PEF: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-93" {
  category                   = "Log Management"
  display_name               = "All Events with level \"Warning\""
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|WarningEvents"
  query                      = "Event | where EventLevelName == \"warning\" | sort by TimeGenerated desc\r\n// Oql: Type=Event EventLevelName=warning // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-94" {
  category                   = "Log Management"
  display_name               = "Windows Firewall Policy settings have changed"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|WindowsFireawallPolicySettingsChanged"
  query                      = "Event | where EventLog == \"Microsoft-Windows-Windows Firewall With Advanced Security/Firewall\" and EventID == 2008 | sort by TimeGenerated desc\r\n// Oql: Type=Event EventLog=\"Microsoft-Windows-Windows Firewall With Advanced Security/Firewall\" EventID=2008 // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
resource "azurerm_log_analytics_saved_search" "res-95" {
  category                   = "Log Management"
  display_name               = "On which machines and how many times have Windows Firewall Policy settings changed"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.res-56.id
  name                       = "LogManagement(azu-logsworkspace-azurefiles-prd)_LogManagement|WindowsFireawallPolicySettingsChangedByMachines"
  query                      = "Event | where EventLog == \"Microsoft-Windows-Windows Firewall With Advanced Security/Firewall\" and EventID == 2008 | summarize AggregatedValue = count() by Computer | limit 500000\r\n// Oql: Type=Event EventLog=\"Microsoft-Windows-Windows Firewall With Advanced Security/Firewall\" EventID=2008 | measure count() by Computer | top 500000 // Args: {OQ: True; WorkspaceId: 00000000-0000-0000-0000-000000000000} // Settings: {PTT: True; SortI: True; SortF: True} // Version: 0.1.122"
}
