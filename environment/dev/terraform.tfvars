rgs = {
  rg1 = {
    name     = "nextops-rg-dev"
    location = "Canada East"
  }
}

vnets = {
  vnet1 = {
    name          = "nextops-vnet-dev"
    rg_name       = "nextops-rg-dev"
    location      = "Canada East"
    address_space = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-dev-subnet"
    virtual_network_name = "nextops-vnet-dev"
    resource_group_name  = "nextops-rg-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name        = "Nextop-VM1-dev"
    rg_name        = "nextops-rg-dev"
    rg1_name       = "Insider-VIP-RG"
    location       = "Canada East"
    vnet_name      = "nextops-vnet-dev"
    subnet_name    = "frontend-dev-subnet"
    nic_name       = "Nextop-NIC1-dev"
    size           = "Standard_F1alds_v7"
    pip_name       = "Nextop-PIP1-dev"
    nsg_name       = "Nextop-NSG1-dev"
    key_vault_name = "nextop-kv-dharm-2027"
  }
}

