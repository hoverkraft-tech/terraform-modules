# OVH security group

Create an OVH public cloud security group through the OpenStack API.

<!-- BEGIN_TF_DOCS -->

<!-- jscpd:ignore-start -->

<!-- prettier-ignore-start -->
<!-- markdownlint-disable MD060 -->
<!-- textlint-disable terminology -->

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.3 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 1.49.0 |
| <a name="requirement_time"></a> [time](#requirement\_time) | ~> 0.9.1 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_openstack"></a> [openstack](#provider\_openstack) | ~> 1.49.0 |
| <a name="provider_time"></a> [time](#provider\_time) | ~> 0.9.1 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [openstack_compute_secgroup_v2.secgroup](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/compute_secgroup_v2) | resource |
| [time_static.last_update](https://registry.terraform.io/providers/hashicorp/time/latest/docs/resources/static) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_customer"></a> [customer](#input\_customer) | Customer for the current deployment | `string` | `""` | no |
| <a name="input_name"></a> [name](#input\_name) | Name to be used on all the resources as identifier | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Region of the security group | `string` | n/a | yes |
| <a name="input_rules"></a> [rules](#input\_rules) | List of rules to add to the security group | `list(any)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Default tags to add to resources | `map(any)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_name"></a> [name](#output\_name) | n/a |

<!-- textlint-enable terminology -->
<!-- markdownlint-enable MD060 -->

<!-- prettier-ignore-end -->

<!-- jscpd:ignore-end -->

<!-- END_TF_DOCS -->
