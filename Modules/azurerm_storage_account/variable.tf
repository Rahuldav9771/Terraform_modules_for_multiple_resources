variable "storage_account" {
    type = map(object({
        name                     = string
        resource_group_name      = string
        location                 = string
        account_tier             = string
        account_replication_type = string
    }))
  
}


variable "storage_container" {
    type = map(object({
        name                  = string
        storage_account_name  = string
        container_access_type = string
    }))
  
}