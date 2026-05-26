resource "azurerm_storage_account" "st" {
    for_each = var.storage_account
    name                     = each.value.name
    resource_group_name      = each.value.resource_group_name   
    location                 = each.value.location
    account_tier             = each.value.account_tier  
    account_replication_type = each.value.account_replication_type
  
}

resource "azurerm_storage_container" "stc" {
    depends_on = [azurerm_storage_account.st]
    for_each = var.storage_container
    name                  = each.value.name
    storage_account_name  = each.value.storage_account_name
    container_access_type = each.value.container_access_type
}