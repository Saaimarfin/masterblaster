resource "azurerm_resource_group" "rg1" {
  for_each = var.rg1
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_storage_account" "stg1" {
  depends_on               = [azurerm_resource_group.rg1]
  for_each                 = var.stg1
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
}

resource "azurerm_virtual_network" "vnet1" {
  for_each            = var.vnet1
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
}

# resource "azurerm_subnet" "snet1" {
#   depends_on           = [azurerm_virtual_network.vnet1]
#   for_each             = var.snet1
#   name                 = each.value.name
#   resource_group_name  = each.value.resource_group_name
#   virtual_network_name = each.value.virtual_network_name
#   address_prefixes     = each.value.address_prefixes
# }








# resource "azurerm_resource_group" "rg2" {
#   name     = "Oppo"
#   location = "West Europe"
# }

# resource "azurerm_resource_group" "rg3" {
#   name     = var.rg3
#   location = "West Europe"
# }

# resource "azurerm_resource_group" "rg4" {
#   name     = var.rg4
#   location = "West Europe"
# }

# resource "azurerm_resource_group" "rg5" {
#   name     = var.rg5
#   location = "West Europe"
# }