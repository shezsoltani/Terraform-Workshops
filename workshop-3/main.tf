# Konfiguriert Terraform Cloud (HCP Terraform) als Remote-Backend, damit GitHub Actions einen gemeinsamen State nutzt
terraform {
  cloud {
    organization = "fh_workshop_terraform"

    # Verknuepft das lokale Arbeitsverzeichnis mit dem Workspace terraform-workshop-3 in der Cloud
    workspaces {
      name = "terraform-workshop-3"
    }
  }
}

