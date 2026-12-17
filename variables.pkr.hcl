variable "subscription_id" {
  type        = string
  description = "Azure subscription ID used by Packer."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group where the resulting managed image is created."
}

variable "resource_group_location" {
  type        = string
  description = "Azure region."
  default     = "westeurope"
}

variable "vm_image_name" {
  type        = string
  description = "Managed image name."
  default     = "azdo-debian-runner"
}

variable "managed_image_name" {
  type        = string
  description = "Legacy managed image name. When null, no managed image is published."
  default     = null
}

variable "managed_image_resource_group_name" {
  type        = string
  description = "Resource group where the legacy managed image is created. Defaults to resource_group_name when null."
  default     = null
}

variable "gallery_name" {
  type        = string
  description = "Azure Compute Gallery (Shared Image Gallery) name. When set, the image is also published as a gallery image version."
  default     = null
}

variable "gallery_resource_group_name" {
  type        = string
  description = "Resource group of the Azure Compute Gallery. Defaults to resource_group_name when null."
  default     = null
}

variable "gallery_image_name" {
  type        = string
  description = "Gallery image definition name. Defaults to vm_image_name when null."
  default     = null
}

variable "gallery_image_version" {
  type        = string
  description = "Gallery image version to publish (semantic version, e.g. 1.0.0). Must be unique per image definition."
  default     = "1.0.0"
}

variable "gallery_image_publisher" {
  type        = string
  description = "Publisher of the gallery image definition (metadata for the definition; not consumed by the azure-arm builder for gallery destinations)."
  default     = null
}

variable "gallery_image_offer" {
  type        = string
  description = "Offer of the gallery image definition (metadata for the definition; not consumed by the azure-arm builder for gallery destinations)."
  default     = null
}

variable "gallery_image_sku" {
  type        = string
  description = "SKU of the gallery image definition (metadata for the definition; not consumed by the azure-arm builder for gallery destinations)."
  default     = null
}

variable "gallery_replication_regions" {
  type        = list(string)
  description = "Regions to replicate the gallery image version to. Defaults to resource_group_location when empty."
  default     = []
}

variable "gallery_storage_account_type" {
  type        = string
  description = "Storage account type for the gallery image version."
  default     = "Standard_LRS"
}

variable "vm_size" {
  type        = string
  description = "Temporary VM size used during image build."
  default     = "Standard_D8s_v5"
}

variable "packages" {
  type        = list(string)
  description = "APT packages to install in the custom runner image."
  default = [
    "build-essential",
    "ca-certificates",
    "curl",
    "git",
    "jq",
    "make",
    "gcc",
    "python3",
    "python3-pip",
    "python3-cryptography",
    "unzip",
    "rsync",
    "zip",
    # Build .iso files
    "xorriso",
    # Virtualization helpers
    "libvirt-daemon-system",
    "libvirt-clients",
  ]
}

variable "enable_pyenv" {
  type        = bool
  description = "Enable pyenv installation."
  default     = true
}

variable "pyenv_python_version" {
  type        = string
  default     = "3.12.4"
  description = "Version of Python to install and enable globally when PyEnv is enabled"
}

variable "test_pyenv" {
  type        = bool
  description = "Enable pyenv test execution."
  default     = false
}

variable "enable_docker" {
  type        = bool
  description = "Enable Docker installation."
  default     = true
}

variable "enable_packer" {
  type        = bool
  description = "Enable Packer installation."
  default     = true
}

variable "enable_qemu" {
  type        = bool
  description = "Enable QEMU installation."
  default     = true
}

variable "enable_azcli" {
  type        = bool
  description = "Enable Azure CLI installation."
  default     = true
}

variable "enable_virtualbox" {
  type        = bool
  description = "Enable VirtualBox installation."
  default     = true
}

variable "enable_nvm" {
  type        = bool
  description = "Enable NVM installation."
  default     = true
}

variable "nvm_version" {
  type        = string
  default     = "v0.40.8"
  description = "See https://github.com/nvm-sh/nvm/tags"
}

variable "nvm_node_version" {
  type        = string
  default     = "26"
  description = ""
}
