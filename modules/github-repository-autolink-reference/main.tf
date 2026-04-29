# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# CONFIGURE A REPOSITORY AUTOLINK REFERENCE
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

terraform {
  required_version = ">= 0.12.26"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

# ---------------------------------------------------------------------------------------------------------------------
# CREATE THE BRANCH PROTECTION RULE
# ---------------------------------------------------------------------------------------------------------------------

resource "github_repository_autolink_reference" "autolink" {
  repository          = var.repository
  key_prefix          = var.key_prefix
  target_url_template = var.target_url_template
  is_alphanumeric     = var.is_alphanumeric
}
