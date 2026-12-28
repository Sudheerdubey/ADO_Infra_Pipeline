pip = {
  pip1 = {
    public_ip_name      = "Dev_public_ip"
    resource_group_name = "Dev_ResourceGroup"
    location            = "Korea Central"
    allocation_method   = "Static"
  }
}

resource_groups = {
  rg1 = {
    resource_group_name = "Dev_ResourceGroup"
    location            = "Korea Central"
  }
}

subnets = {
  snet1 = {
    subnet_name          = "Dev_subnet"
    resource_group_name  = "Dev_ResourceGroup"
    virtual_network_name = "vnet_Dev"
    address_prefixes     = ["10.143.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name              = "Dev-vm"
    nic_name             = "Dev-nic"
    location             = "Korea Central"
    resource_group_name  = "Dev_ResourceGroup"
    virtual_network_name = "vnet_Dev"
    subnet_name          = "Dev_subnet"
    public_ip_name       = "Dev_public_ip"
    admin_username       = "Dev_admin"
    admin_password       = "DevAdmin@123"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "vnet_Dev"
    location            = "Korea Central"
    resource_group_name = "Dev_ResourceGroup"
    address_space       = ["10.143.0.0/16"]
  }
}

nsg = {
  nsg1 = {
    nsg_name            = "Dev_nsg"
    location            = "Korea Central"
    resource_group_name = "Dev_ResourceGroup"
  }
}

nsg_rule = {
  nsg_rule1 = {
    name                        = "SSH-Rule"
    resource_group_name         = "Dev_ResourceGroup"
    network_security_group_name = "Dev_nsg"
    priority                    = 100
    direction                   = "Inbound"
    access                      = "Allow"
    protocol                    = "Tcp"
    source_port_range           = "*"
    destination_port_range      = "22"
    source_address_prefix       = "*"
    destination_address_prefix  = "*"
  }
  nsg_rule2 = {
    name                        = "HTTP-Rule"
    resource_group_name         = "Dev_ResourceGroup"
    network_security_group_name = "Dev_nsg"
    priority                    = 200
    direction                   = "Inbound"
    access                      = "Allow"
    protocol                    = "Tcp"
    source_port_range           = "*"
    destination_port_range      = "80"
    source_address_prefix       = "*"
    destination_address_prefix  = "*"
  }
  nsg_rule3 = {
    name                        = "HTTPS-Rule"
    resource_group_name         = "Dev_ResourceGroup"
    network_security_group_name = "Dev_nsg"
    priority                    = 300
    direction                   = "Inbound"
    access                      = "Allow"
    protocol                    = "Tcp"
    source_port_range           = "*"
    destination_port_range      = "443"
    source_address_prefix       = "*"
    destination_address_prefix  = "*"
  }
}

nsg_association = {
  assoc1 = {
    vm_name             = "Dev-vm"
    nsg_name            = "Dev_nsg"
    resource_group_name = "Dev_ResourceGroup"
  }
}