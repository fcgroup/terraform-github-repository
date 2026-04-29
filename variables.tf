# ---------------------------------------------------------------------------------------------------------------------
# REQUIRED VARIABLES
# ---------------------------------------------------------------------------------------------------------------------

variable "name" {
  description = "The name of the repository."
  type        = string
}

variable "description" {
  description = "A description of the repository."
  type        = string
}

# ---------------------------------------------------------------------------------------------------------------------
# OPTIONAL VARIABLES
# ---------------------------------------------------------------------------------------------------------------------

variable "auto_init" {
  description = "Set to `true` to produce an initial commit in the repository."
  type        = bool
  default     = false
}

variable "gitignore_template" {
  description = "Use the name of the template without the extension, for example `Haskell`. See https://github.com/github/gitignore"
  type        = string
  default     = null
}

variable "license_template" {
  description = "Use the name of the template without the extension, for example `mit` or `mpl-2.0`. See https://github.com/github/choosealicense.com/tree/gh-pages/_licenses"
  type        = string
  default     = null
}

variable "topics" {
  description = "A list of topics for the repository."
  type        = set(string)
  default     = []
}

variable "visibility" {
  description = "Determines the visibility of the repository. One of `private`, `public`, or `internal`. Note that `internal` is only available for GitHub Enterprise tiers."
  type        = string
  default     = "private"

  validation {
    condition     = contains(["private", "public", "internal"], var.visibility)
    error_message = "Visibility must be one of private, public, or internal."
  }
}

variable "homepage_url" {
  description = "URL of a page describing the project."
  type        = string
  default     = ""
}

variable "template_owner" {
  description = "The owner of the template repository."
  type        = string
  default     = null
}

variable "template_repository" {
  description = "The name of the template repository."
  type        = string
  default     = null
}

variable "has_issues" {
  description = "Set to `true` to enable the GitHub Issues features on the repository."
  type        = bool
  default     = false
}

variable "has_projects" {
  description = "Set to `true` to enable the GitHub Projects features on the repository."
  type        = bool
  default     = false
}

variable "has_wiki" {
  description = "Set to `true` to enable the GitHub Wiki features on the repository."
  type        = bool
  default     = false
}

variable "has_downloads" {
  description = "Set to `true` to enable the (deprecated) downloads features on the repository."
  type        = bool
  default     = false
}

variable "has_discussions" {
  description = "Set to `true` to enable discussions on the repository."
  type        = bool
  default     = false
}

variable "allow_merge_commit" {
  description = "Set to false to disable merge commits on the repository."
  type        = bool
  default     = true
}

variable "merge_commit_title" {
  description = "The default merge commit title. One of `PR_TITLE` or `MERGE_MESSAGE`."
  type        = string
  default     = "MERGE_MESSAGE"

  validation {
    condition     = contains(["PR_TITLE", "MERGE_MESSAGE"], var.merge_commit_title)
    error_message = "Merge commit title must be one of PR_TITLE or MERGE_MESSAGE."
  }
}

variable "merge_commit_message" {
  description = "The default merge commit message. One of `PR_BODY`, `PR_TITLE`, or `BLANK`."
  type        = string
  default     = "PR_TITLE"

  validation {
    condition     = contains(["PR_BODY", "PR_TITLE", "BLANK"], var.merge_commit_message)
    error_message = "Merge commit message must be one of PR_BODY, PR_TITLE, or BLANK."
  }
}

variable "allow_squash_merge" {
  description = "Set to false to disable squash merges on the repository."
  type        = bool
  default     = true
}

variable "squash_merge_commit_title" {
  description = "The default squash merge commit title. One of `PR_TITLE` or `COMMIT_OR_PR_TITLE`."
  type        = string
  default     = "COMMIT_OR_PR_TITLE"

  validation {
    condition     = contains(["PR_TITLE", "COMMIT_OR_PR_TITLE"], var.squash_merge_commit_title)
    error_message = "Squash merge commit title must be one of PR_TITLE or COMMIT_OR_PR_TITLE."
  }
}

variable "squash_merge_commit_message" {
  description = "The default squash merge commit message. One of `PR_BODY`, `COMMIT_MESSAGES`, or `BLANK`."
  type        = string
  default     = "COMMIT_MESSAGES"

  validation {
    condition     = contains(["PR_BODY", "COMMIT_MESSAGES", "BLANK"], var.squash_merge_commit_message)
    error_message = "Squash merge commit message must be one of PR_BODY, COMMIT_MESSAGES, or BLANK."
  }
}

variable "allow_rebase_merge" {
  description = "Set to `false` to disable rebase merges on the repository."
  type        = bool
  default     = true
}

variable "allow_auto_merge" {
  description = "Set to `true` to allow auto-merging pull requests on the repository."
  type        = bool
  default     = true
}

variable "allow_update_branch" {
  description = "Set to `true` to allow auto-updating pull request branches."
  type        = bool
  default     = true
}

variable "delete_branch_on_merge" {
  description = "Automatically delete head branch after a pull request is merged."
  type        = bool
  default     = true
}

variable "archived" {
  description = "Specifies if the repository should be archived."
  type        = bool
  default     = false
}

variable "pull_teams" {
  description = "A set of teams allowed to pull this repository."
  type        = set(string)
  default     = []
}

variable "push_teams" {
  description = "A set of team IDs allowed to push to this repository."
  type        = set(string)
  default     = []
}

variable "admin_teams" {
  description = "A set of team IDs allowed to administer this repository."
  type        = set(string)
  default     = []
}

variable "pull_users" {
  description = "A set of GitHub users' IDs allowed to read this repository."
  type        = set(string)
  default     = []
}

variable "push_users" {
  description = "A set of GitHub users' IDs allowed to write to this repository."
  type        = set(string)
  default     = []
}

variable "admin_users" {
  description = "A set of GitHub users' IDs allowed to admin this repository."
  type        = set(string)
  default     = []
}

variable "is_template" {
  description = "Whether or not this repository is a template repository."
  type        = bool
  default     = false
}

variable "archive_on_destroy" {
  description = "Set to `true` to archive the repository instead of deleting on destroy."
  type        = bool
  default     = true
}

variable "pages_enabled" {
  description = "Set to `true` to enable GitHub Pages on the repository."
  type        = bool
  default     = false
}

variable "pages_build_type" {
  description = "The type GitHub Pages site to build. One of `legacy` or `workflow`. If you use `legacy` as built type you need to provide the `source` configuration."
  type        = string
  default     = "workflow"

  validation {
    condition     = contains(["workflow", "legacy"], var.pages_build_type)
    error_message = "Pages build type must be one of `workflow` or `legacy`."
  }
}

variable "pages_branch" {
  description = "The repository branch used to publish the site's source files."
  type        = string
  default     = null
}

variable "pages_path" {
  description = "The path from which the site publishes GitHub pages."
  type        = string
  default     = null
}

variable "pages_custom_domain" {
  description = "The custom domain for the repository. This can only be set after the repository has been created."
  type        = string
  default     = null
}

variable "advanced_security_enabled" {
  description = "Whether or not advanced security features are enabled on the repository. This setting has no effect in public repositories which has this feature enabled by default."
  type        = bool
  default     = true
}

variable "secret_scanning_enabled" {
  description = "Whether or not secret scanning is enabled on the repository. This setting has no effect in public repositories which has this feature enabled by default."
  type        = bool
  default     = true
}

variable "secret_scanning_push_protection_enabled" {
  description = "Whether or not secret scanning push protection is enabled on the repository. This setting has no effect in public repositories which has this feature enabled by default."
  type        = bool
  default     = true
}

variable "vulnerability_alerts" {
  description = "Whether or not security alerts for vulnerable dependencies are enabled on the repository."
  type        = bool
  default     = true
}

variable "ignore_vulnerability_alerts_during_read" {
  description = "Set to `true` to omit calling the vulnerability alerts endpoint so the resource can also be used without admin permissions during read."
  type        = bool
  default     = true
}

variable "web_commit_signoff_required" {
  description = "Set to `true` to require web commit signoff."
  type        = bool
  // We're using a null default here because this setting cannot be changed if managed by the organization.
  default = null
}

variable "default_branch" {
  description = "The name of the default branch for the repository."
  type        = string
  default     = "main"
}

variable "branch_protection_enforce_admins" {
  description = "Setting this to true enforces status checks for repository administrators. In general this should be false to allow admins and service accounts to reconcile branches after a release without creating trailing merge commits -- branches would never be current with one another."
  type        = bool
  default     = true
}

variable "branch_protection_required_status_checks" {
  description = "A set of status checks (contexts) that must pass before a branch can be merged into the protected branch."
  type        = set(string)
  default     = []
}

variable "branch_protection_strict" {
  description = "Setting this to true enforces that a branch be current with the base branch before merging."
  type        = bool
  default     = true
}

variable "dismiss_stale_reviews" {
  description = "Dismiss approved reviews automatically when a new commit is pushed."
  type        = bool
  default     = true
}

variable "require_code_owner_reviews" {
  description = "Whether or not an approval is required from code owners to merge a pull request."
  type        = bool
  default     = true
}

variable "require_signed_commits" {
  description = "Requires all commits in the branch to be signed with GPG."
  type        = bool
  default     = true
}

variable "review_dismissal_restrictions" {
  description = "The list of actor IDs with permission to dismiss reviews."
  type        = set(string)
  default     = []
}

variable "required_approving_review_count" {
  description = "The number of approvals required to satisfy branch protection requirements. This must be a number between 1 and 6."
  type        = number
  default     = 1
}

variable "labels" {
  description = "A set of labels to configure for the repository."
  type = set(object({
    name        = string,
    description = string,
    color       = string
  }))
  default = []
}

variable "enable_github_actions" {
  description = "Whether to enable GitHub Actions for the repository."
  type        = bool
  default     = true
}

variable "allowed_actions" {
  description = "The permissions policy that controls the actions that are allowed to run. One of `all`, `local_only` or `selected`."
  type        = string
  default     = "all"

  validation {
    condition     = contains(["all", "local_only", "selected"], var.allowed_actions)
    error_message = "Allowed actions must be one of all, local_only, or selected."
  }
}

variable "allow_github_owned_actions" {
  description = "Whether to allow GitHub-owned actions."
  type        = bool
  default     = true
}

variable "allow_verified_actions" {
  description = "Whether to allow verified actions."
  type        = bool
  default     = true
}

variable "allowed_actions_patterns" {
  description = "Specifies a list of string-matching patterns to allow specific action(s). Wildcards, tags, and SHAs are allowed."
  type        = set(string)
  default     = []
}

variable "require_linear_history" {
  description = "Setting this to true enforces a linear commit Git history, which prevents anyone from pushing merge commits to a branch."
  type        = bool
  default     = false
}

variable "require_conversation_resolution" {
  description = "Setting this to true requires all conversations on code must be resolved before a pull request can be merged."
  type        = bool
  default     = true
}

variable "allow_default_branch_deletion" {
  description = "Setting this to true allows the branch to be deleted."
  type        = bool
  default     = false
}

variable "allow_force_pushes" {
  description = "Setting this to true allows force pushes to the branch."
  type        = bool
  default     = true
}

variable "push_allowances" {
  description = "A list of actor IDs that are explicitly permitted to push to the branch. Admins have this capability if `enforce_admins` is false."
  type        = set(string)
  default     = []
}

variable "force_push_bypassers" {
  description = "A list of actor IDs that are explicitly permitted to bypass any force push restrictions."
  type        = set(string)
  default     = []
}

variable "pull_request_bypassers" {
  description = "A list of actor names or IDs that are allowed to bypass pull request requirements. Actor names must either begin with a `/` for users or the organization name followed by a `/` for teams."
  type        = set(string)
  default     = []
}

variable "require_last_push_approval" {
  description = "Require that the most recent push must be approved by someone other than the last pusher. Defaults to `false`."
  type        = bool
  default     = false
}

variable "autolink_references" {
  description = "A map of autolink references to configure where the key is the key prefix and the value is the target URL template."
  type        = map(string)
  default     = {}
}
