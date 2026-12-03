# Terraform Workshops – AWS Infrastruktur & CI/CD

**Repository-Link:** https://github.com/shezsoltani/terraform-workshops

Dieses Repository enthält die Infrastructure-as-Code-Lösungen für alle Terraform-Workshops mit AWS, HCP Terraform (Terraform Cloud) und GitHub Actions.

## Projektstruktur

- `workshop-2/` – Multi-Instance EC2 Webserver Setup in einem eigenen VPC
- `workshop-3/` – Hochverfügbare Multi-AZ Web-Infrastruktur mit Application Load Balancer (ALB), HCP Terraform Remote-Backend und manuellen CI/CD-Workflows
- `.github/workflows/` – Manuelle GitHub Actions Pipelines (`terraform-apply.yml` und `terraform-destroy.yml`)

## Why do we need Terraform Cloud (or another remote backend) when we use CI/CD?

CI/CD-Runner (wie GitHub Actions `ubuntu-latest`) sind **flüchtige (ephemere) Container**, die für jeden Workflow-Lauf frisch gestartet und danach vollständig gelöscht werden. Würde Terraform den Zustand lokal in einer `terraform.tfstate`-Datei speichernei nach dem `Apply`-Workflow verloren:

- Ein späterer `Destroy`-Wrkflow hätte keinen State und wüsste nicht, welche AWS-Ressourcen abgebaut werden müssen.
- Ein erneuter `Apply`-Workflow würde versuchen, bereits existierende Ressourcen nochmals anzulegen.
- Zudem verhindert ein Remote-Backend durch **State Locking**, dass zwei gleichzeitig gestartete Pipeline-Läufe den Zustand gegenseitig überschreiben.

Durch **HCP Terraform (Terraform Cloud)** bleibt der `terraform.tfstate` dauerhaft, zentral und gesichert außerhalb der temporären CI/CD-Runner gespeichert.

## Workshop 3: Architektur & Komponenten

- **Netzwerk (`us-east-1`):** Eigenes VPC (`10.10.0.0/16`), Internet Gateway, öffentliche Route Table sowie zwei öffentliche Subnets in `us-east-1a` und `us-east-1b`
- **Compute:** Zwei Ubuntu 22.04 LTS EC2-Instanzen (`t2.micro` via `count = 2`) mit automatischer Apache2-Installation über `user_data`
- **Load Balancing & Security:** Öffentlicher Application Load Balancer (`workshop-3-web-alb`) mit Target Group und HTTP-Listener (Port 80); die Webserver-Security-Group (`workshop-3-web-sg`) erlaubt HTTP-Traffic ausschließlich vom Load Balancer

## CI/CD-Pipelines (GitHub Actions)

Beide Workflows sind über `workflow_dispatch` abgesichert und werden ausschließlich manuell unter **Actions → Run workflow** gestartet:

- **Terraform Create (Apply):** Führt `terraform init`, `validate`, `plan` und `apply -auto-approve` aus
- **Terraform Destroy:** Entfernt alle verwalteten AWS-Ressourcen sauber über `terraform destroy -auto-approve`
