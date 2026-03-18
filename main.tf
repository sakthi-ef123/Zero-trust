# ZPA App Connector Group
resource "zpa_app_connector_group" "datacenter_connectors" {
  name        = "DataCenter-Connectors"
  description = "App Connector Group for internal Data Center"
  enabled     = true
  city_country = "San Jose, US"
  latitude    = "37.3382"
  longitude   = "-121.8863"
  location    = "San Jose, CA, US"
}

# ZPA Server Group
resource "zpa_server_group" "erp_servers" {
  name        = "ERP-Servers"
  description = "Server group hosting ERP systems"
  enabled     = true
  app_connector_groups {
    id = [zpa_app_connector_group.datacenter_connectors.id]
  }
}

# ZPA Segment Group
resource "zpa_segment_group" "finance_group" {
  name        = "Finance-Segment-Group"
  description = "Group for all finance related applications"
  enabled     = true
}

# ZPA Application Segment
resource "zpa_application_segment" "finance_erp" {
  name             = var.app_name
  description      = "Finance ERP Application Segment"
  enabled          = true
  is_cname_enabled = true
  
  domain_names = [var.app_domain]
  
  segment_group_id = zpa_segment_group.finance_group.id
  server_groups {
    id = [zpa_server_group.erp_servers.id]
  }
  
  tcp_port_ranges = ["80", "80", "443", "443"]
}

# ZPA Access Policy Rule
resource "zpa_policy_access_rule" "finance_access_rule" {
  name          = "Finance ERP Access Policy"
  description   = "Allow access to Finance ERP for Finance Group users"
  action        = "ALLOW"
  
  conditions {
    operator = "OR"
    operands {
      object_type = "APP_GROUP"
      lhs         = "id"
      rhs         = zpa_segment_group.finance_group.id
    }
  }
  
  # Note: A real-world policy would enforce Identity-Aware Access (e.g., Azure AD Finance group)
  # conditions {
  #   operator = "AND"
  #   operands {
  #     object_type = "SAML"
  #     lhs         = "<IdP_ID>"
  #     rhs         = "<Finance_Group_ID>"
  #   }
  # }
}
