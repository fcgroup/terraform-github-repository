# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# DEPLOY A GITHUB REPOSITORY WITH CONVENTIONAL SETTINGS
# Extend this module to create repositories that have your conventions codified into the module.
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

terraform {
  required_version = ">= 0.12.26"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.5"
    }
  }
}

# ---------------------------------------------------------------------------------------------------------------------
# CREATE THE REPOSITORY
# ---------------------------------------------------------------------------------------------------------------------

resource "github_repository" "repo" {
  name         = var.name
  description  = var.description
  homepage_url = var.homepage_url
  topics       = var.topics
  is_template  = var.is_template
  archived     = var.archived

  auto_init          = var.auto_init
  gitignore_template = var.gitignore_template
  license_template   = var.license_template

  # The visibility variable defaults to private, but there are valid use cases for public repos.
  # tfsec:ignore:github-repositories-private
  visibility = var.visibility

  dynamic "template" {
    for_each = var.template_owner != null && var.template_repository != null ? [1] : []
    content {
      owner      = var.template_owner
      repository = var.template_repository
    }
  }

  dynamic "pages" {
    for_each = var.pages_enabled ? [1] : []
    content {
      build_type = var.pages_build_type
      cname      = var.pages_custom_domain

      dynamic "source" {
        for_each = var.pages_branch != null && var.pages_path != null ? [1] : []

        content {
          branch = var.pages_branch
          path   = var.pages_path
        }
      }
    }
  }

  security_and_analysis {
    // Advanced security is automatically enabled for public repositories
    // This block is redundant (and potentially misleading) for public repositories.
    dynamic "advanced_security" {
      for_each = var.visibility != "public" && var.advanced_security_enabled ? [1] : []
      content {
        status = "enabled"
      }
    }

    dynamic "secret_scanning" {
      for_each = var.secret_scanning_enabled ? [1] : []
      content {
        status = "enabled"
      }
    }

    dynamic "secret_scanning_push_protection" {
      for_each = var.secret_scanning_push_protection_enabled ? [1] : []
      content {
        status = "enabled"
      }
    }
  }

  vulnerability_alerts                    = var.vulnerability_alerts
  ignore_vulnerability_alerts_during_read = var.ignore_vulnerability_alerts_during_read
  web_commit_signoff_required             = var.web_commit_signoff_required

  has_issues      = var.has_issues
  has_projects    = var.has_projects
  has_wiki        = var.has_wiki
  has_downloads   = var.has_downloads
  has_discussions = var.has_discussions

  allow_merge_commit   = var.allow_merge_commit
  merge_commit_title   = var.merge_commit_title
  merge_commit_message = var.merge_commit_message

  allow_squash_merge          = var.allow_squash_merge
  squash_merge_commit_title   = var.squash_merge_commit_title
  squash_merge_commit_message = var.squash_merge_commit_message

  allow_rebase_merge = var.allow_rebase_merge
  allow_auto_merge   = var.allow_auto_merge

  allow_update_branch    = var.allow_update_branch
  delete_branch_on_merge = var.delete_branch_on_merge

  archive_on_destroy = var.archive_on_destroy
}

# ---------------------------------------------------------------------------------------------------------------------
# SET THE DEFAULT BRANCH
# ---------------------------------------------------------------------------------------------------------------------

resource "github_branch_default" "default" {
  count      = signum(length(var.default_branch))
  repository = github_repository.repo.name
  branch     = var.default_branch
}

# ---------------------------------------------------------------------------------------------------------------------
# CONFIGURE PROTECTION FOR THE DEFAULT BRANCH
# ---------------------------------------------------------------------------------------------------------------------

module "default_branch_protection" {
  source = "./modules/github-branch-protection"

  repository_id = github_repository.repo.id
  pattern       = var.default_branch

  enforce_admins                  = var.branch_protection_enforce_admins
  required_status_checks          = var.branch_protection_required_status_checks
  strict                          = var.branch_protection_strict
  dismiss_stale_reviews           = var.dismiss_stale_reviews
  require_code_owner_reviews      = var.require_code_owner_reviews
  require_signed_commits          = var.require_signed_commits
  require_linear_history          = var.require_linear_history
  require_conversation_resolution = var.require_conversation_resolution
  allows_deletions                = var.allow_default_branch_deletion

  allows_force_pushes  = var.allow_force_pushes
  push_allowances      = var.push_allowances
  force_push_bypassers = var.force_push_bypassers

  review_dismissal_restrictions   = var.review_dismissal_restrictions
  required_approving_review_count = var.required_approving_review_count

  pull_request_bypassers     = var.pull_request_bypassers
  require_last_push_approval = var.require_last_push_approval
}

# ---------------------------------------------------------------------------------------------------------------------
# GRANT READ (PULL) ACCESS TO TEAMS
# ---------------------------------------------------------------------------------------------------------------------

module "pull_teams" {
  for_each = var.pull_teams

  source = "./modules/github-team-repository"

  team_id    = each.value
  repository = github_repository.repo.name
  permission = "pull"
}

# ---------------------------------------------------------------------------------------------------------------------
# GRANT WRITE (PUSH) ACCESS TO TEAMS
# ---------------------------------------------------------------------------------------------------------------------

module "push_teams" {
  for_each = var.push_teams

  source = "./modules/github-team-repository"

  team_id    = each.value
  repository = github_repository.repo.name
  permission = "push"
}

# ---------------------------------------------------------------------------------------------------------------------
# GRANT ADMIN ACCESS TO TEAMS
# ---------------------------------------------------------------------------------------------------------------------

module "admin_teams" {
  for_each = var.admin_teams

  source = "./modules/github-team-repository"

  team_id    = each.value
  repository = github_repository.repo.name
  permission = "admin"
}

# ---------------------------------------------------------------------------------------------------------------------
# SETUP REPOSITORY PULL USERS
# ---------------------------------------------------------------------------------------------------------------------

module "pull_users" {
  for_each = var.pull_users

  source = "./modules/github-repository-collaborator"

  username   = each.value
  repository = github_repository.repo.name
  permission = "pull"
}

# ---------------------------------------------------------------------------------------------------------------------
# SETUP REPOSITORY PUSH USERS
# ---------------------------------------------------------------------------------------------------------------------

module "push_users" {
  for_each = var.push_users

  source = "./modules/github-repository-collaborator"

  username   = each.value
  repository = github_repository.repo.name
  permission = "push"
}

# ---------------------------------------------------------------------------------------------------------------------
# SETUP REPOSITORY ADMIN USERS
# ---------------------------------------------------------------------------------------------------------------------

module "admin_users" {
  for_each = var.admin_users

  source = "./modules/github-repository-collaborator"

  username   = each.value
  repository = github_repository.repo.name
  permission = "admin"
}

# ---------------------------------------------------------------------------------------------------------------------
# SETUP REPOSITORY LABELS
# ---------------------------------------------------------------------------------------------------------------------

resource "github_issue_label" "labels" {
  for_each = { for k, v in var.labels : k.name => v }

  repository  = github_repository.repo.name
  name        = each.key
  description = each.value.description
  color       = each.value.color
}

# ---------------------------------------------------------------------------------------------------------------------
# SETUP GITHUB ACTIONS PERMISSIONS
# ---------------------------------------------------------------------------------------------------------------------

resource "github_actions_repository_permissions" "actions_permissions" {
  repository = github_repository.repo.name

  enabled = var.enable_github_actions

  allowed_actions = var.enable_github_actions ? var.allowed_actions : null

  dynamic "allowed_actions_config" {
    for_each = var.enable_github_actions && var.allowed_actions == "selected" ? [1] : []

    content {
      github_owned_allowed = var.allow_github_owned_actions
      verified_allowed     = var.allow_verified_actions
      patterns_allowed     = var.allowed_actions_patterns
    }
  }
}

# ---------------------------------------------------------------------------------------------------------------------
# CONFIGURE AUTOLINK REFERENCES
# ---------------------------------------------------------------------------------------------------------------------

module "autolink_references" {
  for_each = var.autolink_references

  source = "./modules/github-repository-autolink-reference"

  repository          = github_repository.repo.name
  key_prefix          = each.key
  target_url_template = each.value
}
