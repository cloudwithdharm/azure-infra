rgs = {
  rg1 = {
    name     = "nextops-rg-uat"
    location = "Canada East"
  }
}

vnets = {
  vnet1 = {
    name          = "nextops-vnet-uat"
    rg_name       = "nextops-rg-uat"
    location      = "Canada East"
    address_space = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-uat-subnet"
    virtual_network_name = "nextops-vnet-uat"
    resource_group_name  = "nextops-rg-uat"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name        = "Nextop-VM1-uat"
    rg_name        = "nextops-rg-uat"
    rg1_name       = "Insider-dharm-RG"
    location       = "Canada East"
    vnet_name      = "nextops-vnet-uat"
    subnet_name    = "frontend-uat-subnet"
    nic_name       = "Nextop-NIC1-uat"
    size           = "Standard_F1alds_v7"
    pip_name       = "Nextop-PIP1-uat"
    nsg_name       = "Nextop-NSG1-uat"
    key_vault_name = "nextop-kv-dharm-2027"
  }
}

