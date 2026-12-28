resource "azurerm_resource_group" "Bucket" {
  for_each = var.resource_groups
  name     = each.value.resource_group_name
  location = each.value.location
}