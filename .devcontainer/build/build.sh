#!/usr/bin/env bash

function install_dependencies() {
  apt-get update
  apt-get install -y \
    git \
    gnupg \
    golang-go \
    python3-pip \
    software-properties-common
}

function install_pre_commit() {
  pip3 install pre-commit
}

function install_terraform() {
  wget -O- https://apt.releases.hashicorp.com/gpg | \
    gpg --dearmor | \
    tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

  echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
    https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
    tee /etc/apt/sources.list.d/hashicorp.list

  apt-get update
  apt-get install -y terraform
}

function install_tflint() {
  curl -s https://raw.githubusercontent.com/terraform-linters/tflint/master/install_linux.sh | bash
}

function install_trivy() {
  apt-get update
  apt-get install -y trivy
}

function install_terraform_docs() {
  curl -sSLo ./terraform-docs.tar.gz "https://terraform-docs.io/dl/v0.19.0/terraform-docs-v0.19.0-$(uname)-$(uname -m).tar.gz"
  tar -xzf terraform-docs.tar.gz
  chmod +x terraform-docs
  mv terraform-docs /usr/bin/terraform-docs
  rm terraform-docs.tar.gz
}

function main() {
  install_dependencies
  install_pre_commit
  install_terraform
  install_tflint
  install_trivy
  install_terraform_docs
}

main "$@"
