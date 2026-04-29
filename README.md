# terraform-github-repository

A Terraform module for provisioning a GitHub repository.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.12.26 |
| <a name="requirement_github"></a> [github](#requirement\_github) | ~> 6.5 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_github"></a> [github](#provider\_github) | ~> 6.5 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_admin_teams"></a> [admin\_teams](#module\_admin\_teams) | ./modules/github-team-repository | n/a |
| <a name="module_admin_users"></a> [admin\_users](#module\_admin\_users) | ./modules/github-repository-collaborator | n/a |
| <a name="module_autolink_references"></a> [autolink\_references](#module\_autolink\_references) | ./modules/github-repository-autolink-reference | n/a |
| <a name="module_default_branch_protection"></a> [default\_branch\_protection](#module\_default\_branch\_protection) | ./modules/github-branch-protection | n/a |
| <a name="module_pull_teams"></a> [pull\_teams](#module\_pull\_teams) | ./modules/github-team-repository | n/a |
| <a name="module_pull_users"></a> [pull\_users](#module\_pull\_users) | ./modules/github-repository-collaborator | n/a |
| <a name="module_push_teams"></a> [push\_teams](#module\_push\_teams) | ./modules/github-team-repository | n/a |
| <a name="module_push_users"></a> [push\_users](#module\_push\_users) | ./modules/github-repository-collaborator | n/a |

## Resources

| Name | Type |
| ---- | ---- |
| [github_actions_repository_permissions.actions_permissions](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/actions_repository_permissions) | resource |
| [github_branch_default.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/branch_default) | resource |
| [github_issue_label.labels](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/issue_label) | resource |
| [github_repository.repo](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_description"></a> [description](#input\_description) | A description of the repository. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | The name of the repository. | `string` | n/a | yes |
| <a name="input_admin_teams"></a> [admin\_teams](#input\_admin\_teams) | A set of team IDs allowed to administer this repository. | `set(string)` | `[]` | no |
| <a name="input_admin_users"></a> [admin\_users](#input\_admin\_users) | A set of GitHub users' IDs allowed to admin this repository. | `set(string)` | `[]` | no |
| <a name="input_advanced_security_enabled"></a> [advanced\_security\_enabled](#input\_advanced\_security\_enabled) | Whether or not advanced security features are enabled on the repository. This setting has no effect in public repositories which has this feature enabled by default. | `bool` | `true` | no |
| <a name="input_allow_auto_merge"></a> [allow\_auto\_merge](#input\_allow\_auto\_merge) | Set to `true` to allow auto-merging pull requests on the repository. | `bool` | `true` | no |
| <a name="input_allow_default_branch_deletion"></a> [allow\_default\_branch\_deletion](#input\_allow\_default\_branch\_deletion) | Setting this to true allows the branch to be deleted. | `bool` | `false` | no |
| <a name="input_allow_force_pushes"></a> [allow\_force\_pushes](#input\_allow\_force\_pushes) | Setting this to true allows force pushes to the branch. | `bool` | `true` | no |
| <a name="input_allow_github_owned_actions"></a> [allow\_github\_owned\_actions](#input\_allow\_github\_owned\_actions) | Whether to allow GitHub-owned actions. | `bool` | `true` | no |
| <a name="input_allow_merge_commit"></a> [allow\_merge\_commit](#input\_allow\_merge\_commit) | Set to false to disable merge commits on the repository. | `bool` | `true` | no |
| <a name="input_allow_rebase_merge"></a> [allow\_rebase\_merge](#input\_allow\_rebase\_merge) | Set to `false` to disable rebase merges on the repository. | `bool` | `true` | no |
| <a name="input_allow_squash_merge"></a> [allow\_squash\_merge](#input\_allow\_squash\_merge) | Set to false to disable squash merges on the repository. | `bool` | `true` | no |
| <a name="input_allow_update_branch"></a> [allow\_update\_branch](#input\_allow\_update\_branch) | Set to `true` to allow auto-updating pull request branches. | `bool` | `true` | no |
| <a name="input_allow_verified_actions"></a> [allow\_verified\_actions](#input\_allow\_verified\_actions) | Whether to allow verified actions. | `bool` | `true` | no |
| <a name="input_allowed_actions"></a> [allowed\_actions](#input\_allowed\_actions) | The permissions policy that controls the actions that are allowed to run. One of `all`, `local_only` or `selected`. | `string` | `"all"` | no |
| <a name="input_allowed_actions_patterns"></a> [allowed\_actions\_patterns](#input\_allowed\_actions\_patterns) | Specifies a list of string-matching patterns to allow specific action(s). Wildcards, tags, and SHAs are allowed. | `set(string)` | `[]` | no |
| <a name="input_archive_on_destroy"></a> [archive\_on\_destroy](#input\_archive\_on\_destroy) | Set to `true` to archive the repository instead of deleting on destroy. | `bool` | `true` | no |
| <a name="input_archived"></a> [archived](#input\_archived) | Specifies if the repository should be archived. | `bool` | `false` | no |
| <a name="input_auto_init"></a> [auto\_init](#input\_auto\_init) | Set to `true` to produce an initial commit in the repository. | `bool` | `false` | no |
| <a name="input_autolink_references"></a> [autolink\_references](#input\_autolink\_references) | A map of autolink references to configure where the key is the key prefix and the value is the target URL template. | `map(string)` | `{}` | no |
| <a name="input_branch_protection_enforce_admins"></a> [branch\_protection\_enforce\_admins](#input\_branch\_protection\_enforce\_admins) | Setting this to true enforces status checks for repository administrators. In general this should be false to allow admins and service accounts to reconcile branches after a release without creating trailing merge commits -- branches would never be current with one another. | `bool` | `true` | no |
| <a name="input_branch_protection_required_status_checks"></a> [branch\_protection\_required\_status\_checks](#input\_branch\_protection\_required\_status\_checks) | A set of status checks (contexts) that must pass before a branch can be merged into the protected branch. | `set(string)` | `[]` | no |
| <a name="input_branch_protection_strict"></a> [branch\_protection\_strict](#input\_branch\_protection\_strict) | Setting this to true enforces that a branch be current with the base branch before merging. | `bool` | `true` | no |
| <a name="input_default_branch"></a> [default\_branch](#input\_default\_branch) | The name of the default branch for the repository. | `string` | `"main"` | no |
| <a name="input_delete_branch_on_merge"></a> [delete\_branch\_on\_merge](#input\_delete\_branch\_on\_merge) | Automatically delete head branch after a pull request is merged. | `bool` | `true` | no |
| <a name="input_dismiss_stale_reviews"></a> [dismiss\_stale\_reviews](#input\_dismiss\_stale\_reviews) | Dismiss approved reviews automatically when a new commit is pushed. | `bool` | `true` | no |
| <a name="input_enable_github_actions"></a> [enable\_github\_actions](#input\_enable\_github\_actions) | Whether to enable GitHub Actions for the repository. | `bool` | `true` | no |
| <a name="input_force_push_bypassers"></a> [force\_push\_bypassers](#input\_force\_push\_bypassers) | A list of actor IDs that are explicitly permitted to bypass any force push restrictions. | `set(string)` | `[]` | no |
| <a name="input_gitignore_template"></a> [gitignore\_template](#input\_gitignore\_template) | Use the name of the template without the extension, for example `Haskell`. See https://github.com/github/gitignore | `string` | `null` | no |
| <a name="input_has_discussions"></a> [has\_discussions](#input\_has\_discussions) | Set to `true` to enable discussions on the repository. | `bool` | `false` | no |
| <a name="input_has_downloads"></a> [has\_downloads](#input\_has\_downloads) | Set to `true` to enable the (deprecated) downloads features on the repository. | `bool` | `false` | no |
| <a name="input_has_issues"></a> [has\_issues](#input\_has\_issues) | Set to `true` to enable the GitHub Issues features on the repository. | `bool` | `false` | no |
| <a name="input_has_projects"></a> [has\_projects](#input\_has\_projects) | Set to `true` to enable the GitHub Projects features on the repository. | `bool` | `false` | no |
| <a name="input_has_wiki"></a> [has\_wiki](#input\_has\_wiki) | Set to `true` to enable the GitHub Wiki features on the repository. | `bool` | `false` | no |
| <a name="input_homepage_url"></a> [homepage\_url](#input\_homepage\_url) | URL of a page describing the project. | `string` | `""` | no |
| <a name="input_ignore_vulnerability_alerts_during_read"></a> [ignore\_vulnerability\_alerts\_during\_read](#input\_ignore\_vulnerability\_alerts\_during\_read) | Set to `true` to omit calling the vulnerability alerts endpoint so the resource can also be used without admin permissions during read. | `bool` | `true` | no |
| <a name="input_is_template"></a> [is\_template](#input\_is\_template) | Whether or not this repository is a template repository. | `bool` | `false` | no |
| <a name="input_labels"></a> [labels](#input\_labels) | A set of labels to configure for the repository. | <pre>set(object({<br/>    name        = string,<br/>    description = string,<br/>    color       = string<br/>  }))</pre> | `[]` | no |
| <a name="input_license_template"></a> [license\_template](#input\_license\_template) | Use the name of the template without the extension, for example `mit` or `mpl-2.0`. See https://github.com/github/choosealicense.com/tree/gh-pages/_licenses | `string` | `null` | no |
| <a name="input_merge_commit_message"></a> [merge\_commit\_message](#input\_merge\_commit\_message) | The default merge commit message. One of `PR_BODY`, `PR_TITLE`, or `BLANK`. | `string` | `"PR_TITLE"` | no |
| <a name="input_merge_commit_title"></a> [merge\_commit\_title](#input\_merge\_commit\_title) | The default merge commit title. One of `PR_TITLE` or `MERGE_MESSAGE`. | `string` | `"MERGE_MESSAGE"` | no |
| <a name="input_pages_branch"></a> [pages\_branch](#input\_pages\_branch) | The repository branch used to publish the site's source files. | `string` | `null` | no |
| <a name="input_pages_build_type"></a> [pages\_build\_type](#input\_pages\_build\_type) | The type GitHub Pages site to build. One of `legacy` or `workflow`. If you use `legacy` as built type you need to provide the `source` configuration. | `string` | `"workflow"` | no |
| <a name="input_pages_custom_domain"></a> [pages\_custom\_domain](#input\_pages\_custom\_domain) | The custom domain for the repository. This can only be set after the repository has been created. | `string` | `null` | no |
| <a name="input_pages_enabled"></a> [pages\_enabled](#input\_pages\_enabled) | Set to `true` to enable GitHub Pages on the repository. | `bool` | `false` | no |
| <a name="input_pages_path"></a> [pages\_path](#input\_pages\_path) | The path from which the site publishes GitHub pages. | `string` | `null` | no |
| <a name="input_pull_request_bypassers"></a> [pull\_request\_bypassers](#input\_pull\_request\_bypassers) | A list of actor names or IDs that are allowed to bypass pull request requirements. Actor names must either begin with a `/` for users or the organization name followed by a `/` for teams. | `set(string)` | `[]` | no |
| <a name="input_pull_teams"></a> [pull\_teams](#input\_pull\_teams) | A set of teams allowed to pull this repository. | `set(string)` | `[]` | no |
| <a name="input_pull_users"></a> [pull\_users](#input\_pull\_users) | A set of GitHub users' IDs allowed to read this repository. | `set(string)` | `[]` | no |
| <a name="input_push_allowances"></a> [push\_allowances](#input\_push\_allowances) | A list of actor IDs that are explicitly permitted to push to the branch. Admins have this capability if `enforce_admins` is false. | `set(string)` | `[]` | no |
| <a name="input_push_teams"></a> [push\_teams](#input\_push\_teams) | A set of team IDs allowed to push to this repository. | `set(string)` | `[]` | no |
| <a name="input_push_users"></a> [push\_users](#input\_push\_users) | A set of GitHub users' IDs allowed to write to this repository. | `set(string)` | `[]` | no |
| <a name="input_require_code_owner_reviews"></a> [require\_code\_owner\_reviews](#input\_require\_code\_owner\_reviews) | Whether or not an approval is required from code owners to merge a pull request. | `bool` | `true` | no |
| <a name="input_require_conversation_resolution"></a> [require\_conversation\_resolution](#input\_require\_conversation\_resolution) | Setting this to true requires all conversations on code must be resolved before a pull request can be merged. | `bool` | `true` | no |
| <a name="input_require_last_push_approval"></a> [require\_last\_push\_approval](#input\_require\_last\_push\_approval) | Require that the most recent push must be approved by someone other than the last pusher. Defaults to `false`. | `bool` | `false` | no |
| <a name="input_require_linear_history"></a> [require\_linear\_history](#input\_require\_linear\_history) | Setting this to true enforces a linear commit Git history, which prevents anyone from pushing merge commits to a branch. | `bool` | `false` | no |
| <a name="input_require_signed_commits"></a> [require\_signed\_commits](#input\_require\_signed\_commits) | Requires all commits in the branch to be signed with GPG. | `bool` | `true` | no |
| <a name="input_required_approving_review_count"></a> [required\_approving\_review\_count](#input\_required\_approving\_review\_count) | The number of approvals required to satisfy branch protection requirements. This must be a number between 1 and 6. | `number` | `1` | no |
| <a name="input_review_dismissal_restrictions"></a> [review\_dismissal\_restrictions](#input\_review\_dismissal\_restrictions) | The list of actor IDs with permission to dismiss reviews. | `set(string)` | `[]` | no |
| <a name="input_secret_scanning_enabled"></a> [secret\_scanning\_enabled](#input\_secret\_scanning\_enabled) | Whether or not secret scanning is enabled on the repository. This setting has no effect in public repositories which has this feature enabled by default. | `bool` | `true` | no |
| <a name="input_secret_scanning_push_protection_enabled"></a> [secret\_scanning\_push\_protection\_enabled](#input\_secret\_scanning\_push\_protection\_enabled) | Whether or not secret scanning push protection is enabled on the repository. This setting has no effect in public repositories which has this feature enabled by default. | `bool` | `true` | no |
| <a name="input_squash_merge_commit_message"></a> [squash\_merge\_commit\_message](#input\_squash\_merge\_commit\_message) | The default squash merge commit message. One of `PR_BODY`, `COMMIT_MESSAGES`, or `BLANK`. | `string` | `"COMMIT_MESSAGES"` | no |
| <a name="input_squash_merge_commit_title"></a> [squash\_merge\_commit\_title](#input\_squash\_merge\_commit\_title) | The default squash merge commit title. One of `PR_TITLE` or `COMMIT_OR_PR_TITLE`. | `string` | `"COMMIT_OR_PR_TITLE"` | no |
| <a name="input_template_owner"></a> [template\_owner](#input\_template\_owner) | The owner of the template repository. | `string` | `null` | no |
| <a name="input_template_repository"></a> [template\_repository](#input\_template\_repository) | The name of the template repository. | `string` | `null` | no |
| <a name="input_topics"></a> [topics](#input\_topics) | A list of topics for the repository. | `set(string)` | `[]` | no |
| <a name="input_visibility"></a> [visibility](#input\_visibility) | Determines the visibility of the repository. One of `private`, `public`, or `internal`. Note that `internal` is only available for GitHub Enterprise tiers. | `string` | `"private"` | no |
| <a name="input_vulnerability_alerts"></a> [vulnerability\_alerts](#input\_vulnerability\_alerts) | Whether or not security alerts for vulnerable dependencies are enabled on the repository. | `bool` | `true` | no |
| <a name="input_web_commit_signoff_required"></a> [web\_commit\_signoff\_required](#input\_web\_commit\_signoff\_required) | Set to `true` to require web commit signoff. | `bool` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_full_name"></a> [full\_name](#output\_full\_name) | The full name of the repository in the form `org-name/repo-name`. |
| <a name="output_git_clone_url"></a> [git\_clone\_url](#output\_git\_clone\_url) | The URL that can be provided to `git clone` to clone the repository anonymously via the git protocol. |
| <a name="output_http_clone_url"></a> [http\_clone\_url](#output\_http\_clone\_url) | The URL that can be provided to `git clone` to clone the repository via HTTPS. |
| <a name="output_id"></a> [id](#output\_id) | The ID of the repository. |
| <a name="output_node_id"></a> [node\_id](#output\_node\_id) | The Node ID of the repository. |
| <a name="output_ssh_clone_url"></a> [ssh\_clone\_url](#output\_ssh\_clone\_url) | The URL that can be provided to `git clone` to clone the repository via SSH. |
| <a name="output_svn_url"></a> [svn\_url](#output\_svn\_url) | The URL that can be provided to `svn checkout` to check out the repository via GitHub's Subversion protocol emulation. |
<!-- END_TF_DOCS -->
