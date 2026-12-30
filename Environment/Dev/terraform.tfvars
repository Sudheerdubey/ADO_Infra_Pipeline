pip = {
  pip1 = {
    public_ip_name      = "dev_public_ip"
    resource_group_name = "dev_ResourceGroup"
    location            = "Korea Central"
    allocation_method   = "Static"
  }
}

resource_groups = {
  rg1 = {
    resource_group_name = "dev_ResourceGroup"
    location            = "Korea Central"
  }
}

subnets = {
  snet1 = {
    subnet_name          = "dev_subnet"
    resource_group_name  = "dev_ResourceGroup"
    virtual_network_name = "vnet_dev"
    address_prefixes     = ["10.143.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name              = "dev-vm"
    nic_name             = "dev-nic"
    location             = "Korea Central"
    resource_group_name  = "dev_ResourceGroup"
    virtual_network_name = "vnet_dev"
    subnet_name          = "dev_subnet"
    public_ip_name       = "dev_public_ip"
    admin_username       = "dev_admin"
    admin_password       = "devAdmin@123"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "vnet_dev"
    location            = "Korea Central"
    resource_group_name = "dev_ResourceGroup"
    address_space       = ["10.143.0.0/16"]
  }
}

nsg = {
  nsg1 = {
    nsg_name            = "dev_nsg"
    location            = "Korea Central"
    resource_group_name = "dev_ResourceGroup"
  }
}

nsg_rule = {
  nsg_rule1 = {
    name                        = "SSH-Rule"
    resource_group_name         = "dev_ResourceGroup"
    network_security_group_name = "dev_nsg"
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
    resource_group_name         = "dev_ResourceGroup"
    network_security_group_name = "dev_nsg"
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
    resource_group_name         = "dev_ResourceGroup"
    network_security_group_name = "dev_nsg"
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
    nic_name            = "dev-nic"
    nsg_name            = "dev_nsg"
    resource_group_name = "dev_ResourceGroup"
  }
}