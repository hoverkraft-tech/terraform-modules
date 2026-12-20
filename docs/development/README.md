# Contributing to Terraform Modules

## Local setup

Open the checkout in a [Dev Container](../../.devcontainer/devcontainer.json).
It runs `make setup` automatically to install the tools from
[`.tool-versions`](../../.tool-versions), TFLint plugins and the pre-push hook.

For a local checkout, install Git, Make, Docker, [asdf](https://asdf-vm.com),
Python 3 with pip, cURL, jq and unzip. Add the asdf shims to your `PATH`
and run the same setup from the repository root.

```bash
make setup
make help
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

Run `make ci` before pushing. It runs both checks below without applying fixes.

- `make test` checks Terraform formatting and validates every module with the
  backend disabled. It caches downloaded providers in
  `~/.terraform.d/plugin-cache` unless you set `TF_PLUGIN_CACHE_DIR`.
- `make lint` runs Hoverkraft's Super-Linter in Docker. To narrow a local
  check, pass a path such as `make lint aws/lambda`.

Use `make lint-fix` to apply supported fixes and `make docs` to regenerate
module references. The documentation hook reports changes as a failure.
Review the diff and run it again to check that the output is stable.

Run `pre-commit run --all-files` to exercise the full hook suite, including
TFLint, Checkov and Trivy. The pre-push hook checks files against locally
configured AWS credentials and fails if it finds no credentials to compare.
The devcontainer does not mount host credentials. You can run `make ci`
without an AWS account.

For provider changes, test the affected modules together in a root
configuration to catch incompatible constraints.

Pull requests run the repository linter and validate each tracked module using
the [root Terraform pin](../../.tool-versions) with the backend disabled.
The shared CI report shows both results. After successful checks on the
default branch, the documentation workflow opens a pull request if module
references changed.
