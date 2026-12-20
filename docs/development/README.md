# Contributing to Terraform Modules

## Local setup

Install [asdf](https://asdf-vm.com) and [pre-commit](https://pre-commit.com).
From a checkout, install the pinned tool versions and the pre-push hook.

```bash
asdf install
pre-commit install -t pre-push
```

## Add a module

Copy the template into a provider directory.

```bash
cp -r _template my-provider/my-module
```

Declare the providers, resources, inputs and outputs. Replace the sample
introduction with the module's purpose and an example. Keep the generated
reference between the `BEGIN_TF_DOCS` and `END_TF_DOCS` markers.

## Update dependencies

Declare provider constraints in each module's `required_providers` block.
[Dependabot](../../.github/dependabot.yml) checks those constraints and the
[pre-commit hook revisions](../../.pre-commit-config.yaml) weekly. It groups
compatible updates for the same provider across modules.

Update the [local tool versions](../../.tool-versions) separately.

## Check the changes

```bash
terraform fmt -recursive -check
pre-commit run --all-files
```

Review any generated changes before committing. The hooks run terraform-docs,
TFLint, Checkov and Trivy. For provider changes, test the affected modules
together in a root configuration to catch incompatible constraints.

Pull requests run the repository linter and validate each tracked module using
the [root Terraform pin](../../.tool-versions) with the backend disabled.
The shared CI report shows both results. After successful checks on the
default branch, the documentation workflow opens a pull request if module
references changed.
