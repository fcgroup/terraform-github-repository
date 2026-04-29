variable "repository" {
  description = "The name of the repository."
  type        = string
}

variable "key_prefix" {
  description = "The prefix of the key for the autolink reference."
  type        = string
}

variable "target_url_template" {
  description = "The template of the target URL for the autolink reference."
  type        = string
}

variable "is_alphanumeric" {
  description = "Whether this autolink reference matches alphanumeric characters. If false, the prefix must match a valid URL template domain."
  type        = bool
  default     = true
}
