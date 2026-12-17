source "azure-arm" "debian" {
  subscription_id    = var.subscription_id
  use_azure_cli_auth = true

  location        = var.resource_group_location
  os_type         = "Linux"
  image_publisher = "Debian"
  image_offer     = "debian-12"
  image_sku       = "12-gen2"

  vm_size = var.vm_size

  azure_tags = {
    workload   = "azdo-runner"
    managed_by = "packer"
  }

  # The azure-arm builder has no managed_image_location attribute, so the image is stored in the build location
  managed_image_name                = var.managed_image_name
  managed_image_resource_group_name = var.managed_image_name == null ? null : coalesce(var.managed_image_resource_group_name, var.resource_group_name)

  # Optional Azure Compute Gallery (Shared Image Gallery) destination.
  dynamic "shared_image_gallery_destination" {
    for_each = var.gallery_name == null ? [] : [1]

    content {
      subscription         = var.subscription_id
      resource_group       = coalesce(var.gallery_resource_group_name, var.resource_group_name)
      gallery_name         = var.gallery_name
      image_name           = var.gallery_image_name
      image_version        = var.gallery_image_version
      replication_regions  = coalescelist(var.gallery_replication_regions, [var.resource_group_location])
      storage_account_type = var.gallery_storage_account_type
    }
  }
}

locals {
  azcli_packages = [
    "apt-transport-https",
    "ca-certificates",
    "curl",
    "gnupg",
    "lsb-release",
#    "azure-cli",
  ]

  docker_packages = [
    "ca-certificates",
    "curl",
    "gnupg",
#    "docker-ce",
#    "docker-ce-cli",
#    "containerd.io",
#    "docker-buildx-plugin",
#    "docker-compose-plugin",
  ]

  packer_packages = []

  pyenv_packages = [
    "git",
    "build-essential",
    "curl",
    "ca-certificates",
    "libssl-dev",
    "zlib1g-dev",
    "libbz2-dev",
    "libreadline-dev",
    "libsqlite3-dev",
    "libffi-dev",
    "liblzma-dev",
    "xz-utils",
  ]

  qemu_packages = [
    "ovmf",
    "qemu-kvm",
    "qemu-utils",
  ]

  virtualbox_packages = [
    "fasttrack-archive-keyring",
    "linux-headers-cloud-amd64",
#    "virtualbox-dkms",
#    "virtualbox",
  ]

  enabled_feature_packages = distinct(concat(
    var.enable_azcli ? local.azcli_packages : [],
    var.enable_docker ? local.docker_packages : [],
    var.enable_packer ? local.packer_packages : [],
    var.enable_pyenv ? local.pyenv_packages : [],
    var.enable_qemu ? local.qemu_packages : [],
    var.enable_virtualbox ? local.virtualbox_packages : [],
  ))

  install_packages = distinct(concat(var.packages, local.enabled_feature_packages))

  features = [
    {
      enabled   = true
      script    = "${abspath(path.root)}/scripts/utils-fix-locale.sh"
      template  = null
    },
    {
      enabled   = true
      script    = "${abspath(path.root)}/scripts/utils-azdo-sudo.sh"
      template  = null
    },
    {
      enabled   = var.enable_azcli
      script    = "${abspath(path.root)}/scripts/install-azcli.sh"
      template  = null
    },
    {
      enabled   = var.enable_docker
      script    = "${abspath(path.root)}/scripts/install-docker.sh"
      template  = null
    },
    {
      enabled   = var.enable_packer
      script    = "${abspath(path.root)}/scripts/install-packer.sh"
      template  = null
    },
    {
      enabled   = var.enable_nvm
      script    = "${abspath(path.root)}/scripts/install-nvm.sh"
      template  = {
        nvm_version = var.nvm_version
        nvm_node_version = var.nvm_node_version
      }
    },
    {
      enabled   = var.enable_pyenv
      script    = "${abspath(path.root)}/scripts/install-pyenv.sh"
      template  = {
        python_version = var.pyenv_python_version
      }
    },
    {
      enabled   = var.enable_qemu
      script    = "${abspath(path.root)}/scripts/install-qemu.sh"
      template  = null
    },
    {
      enabled   = var.enable_virtualbox
      script    = "${abspath(path.root)}/scripts/install-virtualbox.sh"
      template  = null
    },
  ]
}

build {
  name = "azdo-debian-runner"
  sources = ["source.azure-arm.debian"]

  provisioner "shell" {
    environment_vars = [
      "PACKAGES=${join(" ", local.install_packages)}",
      "DEBIAN_FRONTEND=noninteractive",
    ]
    script = "${abspath(path.root)}/scripts/install-packages.sh"
  }

  dynamic "provisioner" {
    for_each = {for feature in local.features:
      feature.script => feature.template == null ?
        file(feature.script) : templatefile(feature.script, feature.template)
      if feature.enabled
    }

    labels = ["file"]

    content {
      content = provisioner.value
      destination = "/tmp/${basename(provisioner.key)}"
    }
  }

  dynamic "provisioner" {
    for_each = [for feature in local.features : feature if feature.enabled]

    labels = ["shell"]

    content {
      inline = [
        "chmod +x /tmp/${basename(provisioner.value.script)}",
        "/tmp/${basename(provisioner.value.script)}",
      ]
    }
  }

  dynamic "provisioner" {
    for_each = var.test_pyenv ? [1] : []

    labels = ["shell"]

    content {
      script = "${abspath(path.root)}/scripts/test-pyenv.sh"
    }
  }

  provisioner "shell" {
    inline = [
      "sudo waagent -force -deprovision+user && export HISTSIZE=0 && sync"
    ]
  }
}
