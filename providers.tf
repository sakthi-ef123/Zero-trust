terraform {
  required_providers {
    zpa = {
      source  = "zscaler/zpa"
      version = "~> 3.0"
    }
  }
}

provider "zpa" {
  # Configure ZPA provider
  # These credentials should be set via environment variables.
  # ZPA_CLIENT_ID, ZPA_CLIENT_SECRET, ZPA_CUSTOMER_ID
}
