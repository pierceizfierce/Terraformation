# Private WAF_v2 HTTPS frontend; approved subscription private deployment feature/support, dedicated subnet, available static IP, existing enabled WAF prevention policy, scoped identity and Key Vault certificate required. Validate DNS, trusted backend cert and health before traffic.
resource "azurerm_application_gateway" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  firewall_policy_id  = var.policy_id
  sku {
    name = "WAF_v2"
    tier = "WAF_v2"
  }
  autoscale_configuration {
    min_capacity = 1
    max_capacity = 3
  }
  identity {
    type         = "UserAssigned"
    identity_ids = [var.identity_id]
  }
  gateway_ip_configuration {
    name      = "gateway-subnet"
    subnet_id = var.subnet_id
  }
  frontend_ip_configuration {
    name                          = "private-https"
    subnet_id                     = var.subnet_id
    private_ip_address            = var.frontend_ip
    private_ip_address_allocation = "Static"
  }
  frontend_port {
    name = "https"
    port = 443
  }
  ssl_certificate {
    name                = "frontend-cert"
    key_vault_secret_id = var.certificate_secret_id
  }
  ssl_policy {
    policy_type = "Predefined"
    policy_name = "AppGwSslPolicy20220101S"
  }
  backend_address_pool {
    name  = "private-backends"
    fqdns = [var.backend_fqdn]
  }
  backend_http_settings {
    name                                = "backend-https"
    cookie_based_affinity               = "Disabled"
    port                                = 443
    protocol                            = "Https"
    request_timeout                     = 30
    pick_host_name_from_backend_address = true
    probe_name                          = "healthz"
  }
  probe {
    name                                      = "healthz"
    protocol                                  = "Https"
    path                                      = "/healthz"
    interval                                  = 30
    timeout                                   = 10
    unhealthy_threshold                       = 3
    pick_host_name_from_backend_http_settings = true
    match { status_code = ["200-299"] }
  }
  http_listener {
    name                           = "https-listener"
    frontend_ip_configuration_name = "private-https"
    frontend_port_name             = "https"
    protocol                       = "Https"
    host_name                      = var.frontend_hostname
    require_sni                    = true
    ssl_certificate_name           = "frontend-cert"
  }
  request_routing_rule {
    name                       = "https-to-backend"
    rule_type                  = "Basic"
    priority                   = 100
    http_listener_name         = "https-listener"
    backend_address_pool_name  = "private-backends"
    backend_http_settings_name = "backend-https"
  }
  tags = var.tags
}
