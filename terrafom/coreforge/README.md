# Terraform SOPS Decryption with Post-Quantum Cryptography

The Terraform SOPS provider/module used by this configuration does not currently support the post-quantum (PQ) age recipient configured in `.sops.yaml`.

To work around this limitation, Terraform uses `scripts/sops-decrypt.py` through the HashiCorp `external` provider. The script runs the local SOPS CLI, decrypts the requested file, and returns its contents using Terraform's external data-source JSON protocol.

## Requirements

- **Python 3** available as `python3`.
  - No third-party Python packages are required; the script uses only the standard library.
- **SOPS CLI** installed and available as `sops` in `PATH`.
  - The installed SOPS version must support the post-quantum age recipient used in `.sops.yaml`.
- **The matching private age key** available to SOPS, for example through:
  - `SOPS_AGE_KEY_FILE`, or
  - another SOPS-supported age key configuration.
- **Terraform** installed.
- **HashiCorp External provider** (`hashicorp/external`), declared in `providers.tf`.
- Access to the encrypted files referenced by Terraform under `files/`.

If SOPS is installed under a different executable name or path, set `SOPS_BIN` before running Terraform:

```sh
export SOPS_BIN=/path/to/sops
terraform plan
```

## How It Works

Terraform invokes the script as an external data source:

```hcl
data "external" "talos_sops" {
  program = ["python3", "${path.module}/scripts/sops-decrypt.py"]

  query = {
    source_file = "${path.module}/files/example-secret.yaml"
  }
}
```

The script executes:

```sh
sops --decrypt <source_file>
```

It then returns the plaintext as the `raw` field consumed by Terraform.

> **Security note:** Decrypted values passed into Terraform can be stored in Terraform state. Protect the state file and any remote state backend as sensitive data.
