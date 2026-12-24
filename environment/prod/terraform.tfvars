rgs = {
  rg1 = {
    name     = "nextops-rg-prod"
    location = "Canada East"
  }
}

vnets = {
  vnet1 = {
    name          = "nextops-vnet-prod"
    rg_name       = "nextops-rg-prod"
    location      = "Canada East"
    address_space = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-prod-subnet"
    virtual_network_name = "nextops-vnet-prod"
    resource_group_name  = "nextops-rg-prod"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name        = "Nextop-VM1-prod"
    rg_name        = "nextops-rg-prod"
    rg1_name       = "Insider-dharm-RG"
    location       = "Canada East"
    vnet_name      = "nextops-vnet-prod"
    subnet_name    = "frontend-prod-subnet"
    nic_name       = "Nextop-NIC1-prod"
    size           = "Standard_F1alds_v7"
    pip_name       = "Nextop-PIP1-prod"
    nsg_name       = "Nextop-NSG1-prod"
    key_vault_name = "nextop-kv-dharm-2027"
  }
}

