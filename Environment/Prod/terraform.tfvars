pip = {
  pip1 = {
    public_ip_name      = "prod_public_ip"
    resource_group_name = "prod_ResourceGroup"
    location            = "Korea Central"
    allocation_method   = "Static"
  }
}

resource_groups = {
  rg1 = {
    resource_group_name = "prod_ResourceGroup"
    location            = "Korea Central"
  }
}

subnets = {
  snet1 = {
    subnet_name          = "prod_subnet"
    resource_group_name  = "prod_ResourceGroup"
    virtual_network_name = "vnet_prod"
    address_prefixes     = ["10.145.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name              = "prod-vm"
    nic_name             = "prod-nic"
    location             = "Korea Central"
    resource_group_name  = "prod_ResourceGroup"
    virtual_network_name = "vnet_prod"
    subnet_name          = "prod_subnet"
    public_ip_name       = "prod_public_ip"
    admin_username       = "prod_admin"
    admin_password       = "prodAdmin@123"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "vnet_prod"
    location            = "Korea Central"
    resource_group_name = "prod_ResourceGroup"
    address_space       = ["10.145.0.0/16"]
  }
}

nsg = {
  nsg1 = {
    nsg_name            = "prod_nsg"
    location            = "Korea Central"
    resource_group_name = "prod_ResourceGroup"
  }
}

nsg_rule = {
  nsg_rule1 = {
    name                        = "SSH-Rule"
    resource_group_name         = "prod_ResourceGroup"
    network_security_group_name = "prod_nsg"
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
    resource_group_name         = "prod_ResourceGroup"
    network_security_group_name = "prod_nsg"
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
    resource_group_name         = "prod_ResourceGroup"
    network_security_group_name = "prod_nsg"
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
    nic_name            = "prod-nic"
    nsg_name            = "prod_nsg"
    resource_group_name = "prod_ResourceGroup"
  }
}
