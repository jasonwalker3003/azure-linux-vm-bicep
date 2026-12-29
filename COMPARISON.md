# Terraform vs Bicep

| | Terraform | Bicep |
|---|---|---|
| Who makes it, which clouds | HashiCorp (IBM). Any cloud or service with a provider: Azure, AWS, GCP, GitHub, Entra ID, Kubernetes | Microsoft. Azure only; it compiles to ARM templates |
| Where the record of what exists lives | A state file I have to store and lock: my `tfstate` blob container, one key per project | Azure itself. No state file; the deployment history is in the resource group |
| Preview before changing | `terraform plan` (and `plan -detailed-exitcode` for drift checks) | `az deployment group what-if` |
| Modules and reuse | Module folders with variables and outputs, plus the public Terraform Registry; `moved` blocks when refactoring | `module` files with params and outputs, plus Azure Verified Modules; `.bicepparam` files for values |
| New Azure features on day one | Waits for the azurerm provider to add them; sometimes weeks, and major versions change the syntax (5.x needed `node_provisioning_profile`) | Yes, straight away, because it uses the Azure API versions directly |
| Removing a resource you deleted from the code | `plan` shows a destroy and `apply` deletes it | Left in place in the default (incremental) mode; needs a deployment stack or a manual delete |
| Secrets and state | State holds every attribute in plain text (keys, IPs, sometimes passwords), so it's private storage with Entra ID auth. Kept my IP and key out with `TF_VAR_` and pipeline secrets | No state to leak; `@secure()` keeps values out of deployment history. Kept my IP and key out with `readEnvironmentVariable` in `main.bicepparam` |
| I'd pick it when... | The organisation uses more than one cloud, or manages GitHub, Entra or DNS alongside Azure, or Terraform is already the standard | The organisation is Azure-only and wants no state file, new features immediately and Microsoft's own tooling and support |
