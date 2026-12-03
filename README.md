# Terraform Workshops – AWS Infrastruktur & CI/CD

Dieses Repository enthält die Infrastructure-as-Code-Lösungen für die Terraform-Workshops mit AWS, HCP Terraform (Terraform Cloud) und GitHub Actions.

## Projektstruktur

- `workshop-2/` – Multi-Instance EC2 Webserver Setup in einem eigenen VPC
- `workshop-3/` – Hochverfügbare Multi-AZ Web-Infrastruktur mit Application Load Balancer (ALB), HCP Terraform Remote-Backend und manuellen CI/CD-Workflows
- `.github/workflows/` – Manuelle GitHub Actions Pipelines (`terraform-apply.yml` und `terraform-destroy.yml`)

## Workshop 3: Architektur & Komponenten

- **Netzwerk (`us-east-1`):** Eigenes VPC (`10.10.0.0/16`), Internet Gateway, öffentliche Route Table sowie zwei öffentliche Subnets in `us-east-1a` und `us-east-1b`
- **Compute:** Zwei Ubuntu 22.04 LTS EC2-Instanzen (`t2.micro` via `count = 2`) mit automatischer Apache2-Installation über `user_data`
- **Load Balancing & Security:** Öffentlicher Application Load Bala3-web-alb`) mit Target Group und HTTP-Listener (Port 80); die Webserver-Security-Group (`workshop-3-web-sg`) erlaubt HTTP-Traffic ausschließlich vom Load Balancer
- **Remote State:** Speicherung des Terraform-States in **HCP Terraform** (Organisation `fh_workshop_terraform`, Workspace `terraform-workshop-3`)

## CI/CD-Pipelines (GitHub Actions)

Beide Workflows sind über `workflow_dispatch` abgesichert und werden ausschließlich manuell unter **Actions → Run workflow** gestartet:

- **Terraform Create (Apply):** Führt `terraform init`, `validate`, `plan` und `apply -auto-approve` aus
- **Terraform Destroy:** Entfernt alle verwalteten AWS-Ressourcen sauber über `terraform destroy -auto-approve`

### Benötigte GitHub Repository Secrets

- `TF_API_TOKEN` – API-Token für HCP Terraform
- `AWS_ACCESS_KEY_ID` – Temporäre AWS Academy Access Key ID
- `AWS_SECRET_ACCESS_KEY` – Temporärer AWS Academy Secret Access Key
- `AWS_SESSION_TOKEN` – Temporäres AWS Academy Session Token
