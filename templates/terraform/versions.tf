terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      # 6.x is required for the dotnet10 Lambda runtime; 5.x rejects it as an
      # invalid runtime value.
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}
