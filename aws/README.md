# Upgrade the AWS modules

These modules require `hashicorp/aws >= 6.65.0, < 7.0.0`. Terraform selects one
provider version across the root configuration and its child modules. Upgrade
all AWS modules in a given stack together. You can keep the
[pinned Terraform CLI](../.tool-versions).

## Prepare the existing stack on AWS provider 4

Save a recoverable state snapshot. Start with a clean plan on the latest
4.x provider allowed by the old modules. Review the dependency lockfile.

## Migrate through AWS provider 5

Follow the [AWS provider 5 upgrade guide](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/guides/version-5-upgrade).
Older module releases constrain AWS to 4.x. For the intermediate step, use
a migration branch of the old modules with the AWS constraints changed to
`~> 5.0` and update the root constraint too. Run `terraform init -upgrade`,
`terraform validate` and `terraform plan` on 5.100.0. Resolve the upgrade
warnings and review any state changes before proceeding.

## Upgrade to AWS provider 6

Follow the [AWS provider 6 upgrade guide](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/guides/version-6-upgrade).
Switch all AWS module sources to this release and update the root constraint.
Repeat initialization, validation and planning in each workspace. Check the
selected versions in `.terraform.lock.hcl` and review any unrelated upgrades.

## Review the plan

- Lambda now defaults to Python 3.13. Test the deployment package and layers
  against the [target runtime](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html).
  Set `runtime` explicitly for other runtimes. If upgrading from a version that
  ignored `vpc_config` and `dead_letter_config`, check subnet access, security
  groups and execution role permissions.
- IAM role policies and attachments now have separate resource addresses.
  Check existing attachments before applying. The default empty managed policy
  list enforces no attachments. Pass `null` to leave them externally managed.
  A nonempty inline policy map manages that set exclusively.
- RDS no longer requires the TLS provider. Its optional Serverless v2
  configuration accepts an object with numeric `min_capacity` and
  `max_capacity` values. Omit the object when using fixed capacity.
- EKS add-ons retain overwrite behavior on create and update. Check Elastic IPs
  and S3 lifecycle configurations for unexpected replacements.

CI validates modules with the backend disabled. It cannot verify the plan for
your state or the behavior of deployed Lambda packages.
