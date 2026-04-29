<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.12.26 |
| <a name="requirement_github"></a> [github](#requirement\_github) | ~> 6.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_github"></a> [github](#provider\_github) | ~> 6.0 |

## Resources

| Name | Type |
|------|------|
| [github_repository_autolink_reference.autolink](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_autolink_reference) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_key_prefix"></a> [key\_prefix](#input\_key\_prefix) | The prefix of the key for the autolink reference. | `string` | n/a | yes |
| <a name="input_repository"></a> [repository](#input\_repository) | The name of the repository. | `string` | n/a | yes |
| <a name="input_target_url_template"></a> [target\_url\_template](#input\_target\_url\_template) | The template of the target URL for the autolink reference. | `string` | n/a | yes |
| <a name="input_is_alphanumeric"></a> [is\_alphanumeric](#input\_is\_alphanumeric) | Whether this autolink reference matches alphanumeric characters. If false, the prefix must match a valid URL template domain. | `bool` | `true` | no |
<!-- END_TF_DOCS -->
