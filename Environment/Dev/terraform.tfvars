resource_group = {
    rg1 = {
        name     = "resource_group1"
        location = "eastus"
    }
    rg2 = {
        name     = "resource_group2"
        location = "eastus2"
    }
}

virtual_network = {
    vnet1 = {
        name                = "vnet-terraform-01"
        resource_group_name = "resource_group1"
        location            = "eastus"
        address_space       = ["10.0.0.0/16"]
    }
    vnet2 = {
        name                = "vnet-terraform-02"
        resource_group_name = "resource_group2"
        location            = "eastus2"
        address_space       = ["10.1.0.0/16"]
    }
}

subnet = {
    subnet1 = {
        name                 = "subnet-terraform-01"
        resource_group_name  = "resource_group1"
        virtual_network_name = "vnet-terraform-01"
        address_prefixes     = ["10.0.1.0/24"]
    }
    subnet2 = {
        name                 = "subnet-terraform-02"
        resource_group_name  = "resource_group2"
        virtual_network_name = "vnet-terraform-02"
        address_prefixes     = ["10.1.1.0/24"]
    }
}

storage_account = {
    sa1 = {
        name                     = "stterraform0198"
        resource_group_name      = "resource_group1"
        location                 = "eastus"
        account_tier             = "Standard"
        account_replication_type = "LRS"
    }
    sa2 = {
        name                     = "stterraform0298"
        resource_group_name      = "resource_group2"
        location                 = "eastus2"
        account_tier             = "Standard"
        account_replication_type = "LRS"
    }
}

storage_container = {
    stc1 = {
        name                  = "stc-terraform-01"
        storage_account_name  = "stterraform0198"
        container_access_type = "private"
    }
    stc2 = {
        name                  = "stc-terraform-02"
        storage_account_name  = "stterraform0298"
        container_access_type = "private"
    }
}

load_balancer = {
    lb1 = {
        name                = "lb-terraform-01"
        resource_group_name = "resource_group1"
        location            = "eastus"
        public_ip_name      = "pip-terraform-01"

    }
}

network_interface = {
    nic1 = {
        name                 = "nic-terraform-01"
        resource_group_name  = "resource_group1"
        location             = "eastus"
        subnet_name           = "subnet-terraform-01"
        virtual_network_name  = "vnet-terraform-01"
    }
    nic2 = {
        name                 = "nic-terraform-02"
        resource_group_name  = "resource_group2"
        location             = "eastus2"
        subnet_name           = "subnet-terraform-02"
        virtual_network_name  = "vnet-terraform-02"
            }
}

public_ip = {
    pip1 = {
        name                 = "pip-terraform-01"
        resource_group_name  = "resource_group1"
        location             = "eastus"
    }
    pip2 = {
        name                 = "pip-terraform-02"
        resource_group_name  = "resource_group2"
        location             = "eastus2"
    }
}
  