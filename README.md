# Complete Assignment Submission (GitHub Actions Runner & Terraform Modules)

- **GitHub User / Repo:** `patilshrey1714-cell/surgeTraining` (`https://github.com/patilshrey1714-cell/surgeTraining`)
- **Local Path:** `C:\Users\patil\IdeaProjects\surgeTraining`

## Archive Contents
1. **`01-github-self-hosted-runner/`** — Private repository setup, branch protection ruleset docs (`PR required`), dummy workflow (`.github/workflows/dummy.yml`), verification script (`scripts/verify-runner.sh`), and setup documentation.
2. **`02-terraform-modules-and-exploration/`** — Complete Terraform project for Assignment 2:
    - **Task 1:** Reusable modules for `aks`, `acr`, `storage-account`, `jenkins-vms` (2 Linux VMs using `for_each`), and `vnet`.
    - **Task 2:** Exploration files for Terraform data types (`exploration/data_types.tf`) and `data`, `import`, and `outputs` blocks (`exploration/blocks_exploration.tf`).
    - **Task 3:** Post-creation Jenkins bootstrap script (`scripts/install-jenkins.sh`) attached via `custom_data`.
    - **Task 4:** GitHub Actions workflow (`.github/workflows/terraform.yml`) running `terraform fmt`, `init`, and `validate`.
    - **Configurations:** Pre-filled `variables.tf` with your SSH public key, `environments/dev/terraform.tfvars` with unique sample Azure resource names, and `.env.dummy.example`.
