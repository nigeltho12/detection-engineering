terraform {
  required_providers {
    datadog = {
      source  = "DataDog/datadog"
      version = "~> 3.0"
    }
  }
}

# Credentials are supplied via environment variables, never committed:
#   DD_API_KEY and DD_APP_KEY
provider "datadog" {}
