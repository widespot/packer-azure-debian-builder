# Packer Debian Builder with nested virtualization (Docker, Qemu + VirtualBox)
> Build VM image in ... an Azure Virtual Machine!

This Packer template builds a Debian 12 Azure Virtual Machine designed to build other VM images
* Packer pre installed
* **Docker**, **VirtualBox** and **QEMU** nested virtualization configured
* Common build tools installed (**git**, **xorriso**, **curl**, etc)

> Ideal for imaging Elastic Azure DevOps CI/CD agents designed to build VM images

----

## Quickstart
Packer doesn't come with a modular way to import libraries.
For using this project in yours, we advise to clone this repo a submodule or nested git
```shell
# As submodule
git submodule add https://github.com/widespot/packer-azure-debian-builder.git
# As nested git
#git clone https://github.com/widespot/packer-azure-debian-builder.git
echo "azure_subscription_id = \"<your-subscription-id>\"" >> variables.pkrvars.hcl
packer build --var-file ./variables.pkrvars.hcl ./packer-azure-debian-builder
```

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_enable_azcli"></a> [enable\_azcli](#input\_enable\_azcli) | Enable Azure CLI installation. | `bool` | `true` | no |
| <a name="input_enable_docker"></a> [enable\_docker](#input\_enable\_docker) | Enable Docker installation. | `bool` | `true` | no |
| <a name="input_enable_nvm"></a> [enable\_nvm](#input\_enable\_nvm) | Enable NVM installation. | `bool` | `true` | no |
| <a name="input_enable_packer"></a> [enable\_packer](#input\_enable\_packer) | Enable Packer installation. | `bool` | `true` | no |
| <a name="input_enable_pyenv"></a> [enable\_pyenv](#input\_enable\_pyenv) | Enable pyenv installation. | `bool` | `true` | no |
| <a name="input_enable_qemu"></a> [enable\_qemu](#input\_enable\_qemu) | Enable QEMU installation. | `bool` | `true` | no |
| <a name="input_enable_virtualbox"></a> [enable\_virtualbox](#input\_enable\_virtualbox) | Enable VirtualBox installation. | `bool` | `true` | no |
| <a name="input_gallery_image_name"></a> [gallery\_image\_name](#input\_gallery\_image\_name) | Gallery image definition name. Defaults to vm\_image\_name when null. | `string` | `null` | no |
| <a name="input_gallery_image_offer"></a> [gallery\_image\_offer](#input\_gallery\_image\_offer) | Offer of the gallery image definition (metadata for the definition; not consumed by the azure-arm builder for gallery destinations). | `string` | `null` | no |
| <a name="input_gallery_image_publisher"></a> [gallery\_image\_publisher](#input\_gallery\_image\_publisher) | Publisher of the gallery image definition (metadata for the definition; not consumed by the azure-arm builder for gallery destinations). | `string` | `null` | no |
| <a name="input_gallery_image_sku"></a> [gallery\_image\_sku](#input\_gallery\_image\_sku) | SKU of the gallery image definition (metadata for the definition; not consumed by the azure-arm builder for gallery destinations). | `string` | `null` | no |
| <a name="input_gallery_image_version"></a> [gallery\_image\_version](#input\_gallery\_image\_version) | Gallery image version to publish (semantic version, e.g. 1.0.0). Must be unique per image definition. | `string` | `"1.0.0"` | no |
| <a name="input_gallery_name"></a> [gallery\_name](#input\_gallery\_name) | Azure Compute Gallery (Shared Image Gallery) name. When set, the image is also published as a gallery image version. | `string` | `null` | no |
| <a name="input_gallery_replication_regions"></a> [gallery\_replication\_regions](#input\_gallery\_replication\_regions) | Regions to replicate the gallery image version to. Defaults to resource\_group\_location when empty. | `list(string)` | `[]` | no |
| <a name="input_gallery_resource_group_name"></a> [gallery\_resource\_group\_name](#input\_gallery\_resource\_group\_name) | Resource group of the Azure Compute Gallery. Defaults to resource\_group\_name when null. | `string` | `null` | no |
| <a name="input_gallery_storage_account_type"></a> [gallery\_storage\_account\_type](#input\_gallery\_storage\_account\_type) | Storage account type for the gallery image version. | `string` | `"Standard_LRS"` | no |
| <a name="input_managed_image_name"></a> [managed\_image\_name](#input\_managed\_image\_name) | Legacy managed image name. When null, no managed image is published. | `string` | `null` | no |
| <a name="input_managed_image_resource_group_name"></a> [managed\_image\_resource\_group\_name](#input\_managed\_image\_resource\_group\_name) | Resource group where the legacy managed image is created. Defaults to resource\_group\_name when null. | `string` | `null` | no |
| <a name="input_nvm_node_version"></a> [nvm\_node\_version](#input\_nvm\_node\_version) | n/a | `string` | `"26"` | no |
| <a name="input_nvm_version"></a> [nvm\_version](#input\_nvm\_version) | See https://github.com/nvm-sh/nvm/tags | `string` | `"v0.40.8"` | no |
| <a name="input_packages"></a> [packages](#input\_packages) | APT packages to install in the custom runner image. | `list(string)` | <pre>[<br/>  "build-essential",<br/>  "ca-certificates",<br/>  "curl",<br/>  "git",<br/>  "jq",<br/>  "make",<br/>  "gcc",<br/>  "python3",<br/>  "python3-pip",<br/>  "python3-cryptography",<br/>  "unzip",<br/>  "rsync",<br/>  "zip",<br/>  "xorriso",<br/>  "libvirt-daemon-system",<br/>  "libvirt-clients"<br/>]</pre> | no |
| <a name="input_pyenv_python_version"></a> [pyenv\_python\_version](#input\_pyenv\_python\_version) | Version of Python to install and enable globally when PyEnv is enabled | `string` | `"3.12.4"` | no |
| <a name="input_resource_group_location"></a> [resource\_group\_location](#input\_resource\_group\_location) | Azure region. | `string` | `"westeurope"` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group where the resulting managed image is created. | `string` | n/a | yes |
| <a name="input_subscription_id"></a> [subscription\_id](#input\_subscription\_id) | Azure subscription ID used by Packer. | `string` | n/a | yes |
| <a name="input_test_pyenv"></a> [test\_pyenv](#input\_test\_pyenv) | Enable pyenv test execution. | `bool` | `false` | no |
| <a name="input_vm_image_name"></a> [vm\_image\_name](#input\_vm\_image\_name) | Managed image name. | `string` | `"azdo-debian-runner"` | no |
| <a name="input_vm_size"></a> [vm\_size](#input\_vm\_size) | Temporary VM size used during image build. | `string` | `"Standard_D8s_v5"` | no |
<!-- END_TF_DOCS -->

### Generate this doc
```bash
terraform-docs --show inputs markdown table --output-file README.md --indent 2 .
```

## Dev
```shell
cp variables.pkrvars.hcl.example variables.pkrvars.hcl
packer init .
packer validate .
packer build .
```
