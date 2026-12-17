# Authenticate the GitHub provider

Configure a GitHub App or a classic token with administrative access. See the
[GitHub provider documentation](https://registry.terraform.io/providers/integrations/github/latest/docs)
for authentication options.

## Using a GitHub App

```hcl
provider "github" {
  owner = var.github_organization
  # Set GITHUB_APP_ID, GITHUB_APP_INSTALLATION_ID and GITHUB_APP_PEM_FILE.
  app_auth {}
}
```

## Using a GitHub token (classic)

```hcl
provider "github" {
  owner = var.github_organization
  # Set GITHUB_TOKEN in your shell.
}
```
