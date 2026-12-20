terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

# Leave 'owner' blank for a personal account; it reads GITHUB_TOKEN automatically
provider "github" {}

# 1. Create the repository
resource "github_repository" "demo_repo" {
  name        = "terraform-managed-demo"
  description = "Created and managed via Terraform"
  visibility  = "public"
  auto_init   = true # Creates an initial commit with a README
}

# 2. Enforce branch protection on 'main' (Industry Standard)
resource "github_branch_protection" "main_protection" {
  repository_id = github_repository.demo_repo.node_id
  pattern       = "main"

  required_pull_request_reviews {
    required_approving_review_count = 1
  }
}

# 3. Automatically seed a starter file (e.g., a GitHub Actions workflow)
resource "github_repository_file" "ci_workflow" {
  repository          = github_repository.demo_repo.name
  branch              = "main"
  file                = ".github/workflows/ci.yml"
  commit_message      = "chore: add baseline CI workflow via Terraform"
  overwrite_on_create = true

  content = <<-EOT
    name: CI
    on: [push, pull_request]
    jobs:
      check:
        runs-on: ubuntu-latest
        steps:
          - run: echo "Managed by Terraform!"
  EOT
}
