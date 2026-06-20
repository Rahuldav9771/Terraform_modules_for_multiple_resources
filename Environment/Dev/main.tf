module "resource_group" {
    source = "../../Modules/azurerm_resource_group"
   resource_group = var.resource_group
    }

module "virtual_network" {
    depends_on = [module.resource_group]
    source = "../../Modules/azurerm_virtual_network"
    virtual_network = var.virtual_network
}

module "subnet" { 
        depends_on = [module.virtual_network]
    source = "../../Modules/azurerm_subnet"
    subnet = var.subnet
}

module "storage_account" {
    depends_on = [module.resource_group]
    source = "../../Modules/azurerm_storage_account"
    storage_account = var.storage_account
    storage_container = var.storage_container
}
  
module "network_interface" {
    depends_on = [module.subnet]
    source = "../../Modules/azurerm_network_interface"
    network_interface = var.network_interface
}   

module "public_ip" {
    depends_on = [module.resource_group]
    source = "../../Modules/azurerm_public_ip"
    public_ip = var.public_ip
}

module "load_balancer" {
    depends_on = [module.resource_group ,module.public_ip]
    source = "../../Modules/azurerm_load_balancer"
    load_balancer = var.load_balancer
}
