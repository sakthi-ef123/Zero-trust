output "app_connector_group_id" {
  description = "The ID of the App Connector Group"
  value       = zpa_app_connector_group.datacenter_connectors.id
}

output "application_segment_id" {
  description = "The ID of the Application Segment"
  value       = zpa_application_segment.finance_erp.id
}
