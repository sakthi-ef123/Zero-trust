variable "app_name" {
  type        = string
  description = "Name of the application segment"
  default     = "Finance ERP System"
}

variable "app_domain" {
  type        = string
  description = "Domain of the internal application"
  default     = "erp.internal.company.com"
}
