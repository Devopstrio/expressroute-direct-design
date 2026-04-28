provider "azurerm" {
  features {}
}

# --- Network Foundation (Azure) ---

resource "azurerm_resource_group" "net" {
  name     = "rg-${var.project_name}-foundation-${var.environment}"
  location = var.location
}

# --- ExpressRoute Direct Port Pair ---

resource "azurerm_express_route_port" "direct" {
  name                = "erdp-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.net.name
  location            = azurerm_resource_group.net.location
  peering_location    = var.peering_location
  bandwidth_in_gbps   = 100
  encapsulation       = "Dot1Q"
}

# --- ExpressRoute Circuit on Direct Port ---

resource "azurerm_express_route_circuit" "circuit" {
  name                  = "erc-${var.project_name}-prod-${var.environment}"
  resource_group_name   = azurerm_resource_group.net.name
  location              = azurerm_resource_group.net.location
  service_provider_name = "ExpressRouteDirect"
  peering_location      = var.peering_location
  bandwidth_in_mbps     = 10000
  sku {
    tier   = "Premium"
    family = "MeteredData"
  }

  express_route_port_id = azurerm_express_route_port.direct.id
}

# --- Virtual WAN Global Hub ---

resource "azurerm_virtual_wan" "global" {
  name                = "vwan-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.net.name
  location            = azurerm_resource_group.net.location
}

resource "azurerm_virtual_hub" "region_hub" {
  name                = "vhub-${var.location}-${var.environment}"
  resource_group_name = azurerm_resource_group.net.name
  location            = azurerm_resource_group.net.location
  virtual_wan_id      = azurerm_virtual_wan.global.id
  address_prefix      = "10.0.0.0/23"
}

# --- Institutional Design Store (Postgres) ---

resource "azurerm_postgresql_flexible_server" "net" {
  name                   = "psql-${var.project_name}-metadata-${var.environment}"
  resource_group_name    = azurerm_resource_group.net.name
  location               = azurerm_resource_group.net.location
  version                = "13"
  administrator_login    = "netadmin"
  administrator_password = var.db_password
  storage_mb             = 32768
  sku_name               = "GP_Standard_D2ds_v4"
}

# --- Network Secrets & Certificates ---

resource "azurerm_key_vault" "net" {
  name                        = "kv-erd-design-${var.environment}"
  location                    = azurerm_resource_group.net.location
  resource_group_name         = azurerm_resource_group.net.name
  enabled_for_disk_encryption = true
  tenant_id                   = var.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  sku_name = "standard"
}
