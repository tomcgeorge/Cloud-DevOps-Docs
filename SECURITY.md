# Security Guidance

This repository is intended for learning. Use placeholders for any real credentials and keep secrets out of version control.

## Credential Configuration
- Prefer environment variables, AWS CLI profiles, or instance roles over hardcoding.
- For Terraform, use backend/state credentials via env vars or supported keychains.
- For Kubernetes, rely on Secrets with encryption at rest; never embed creds in manifests.
- Rotate keys regularly and remove unused identities.

## Secret Management
- Use a secret manager (e.g., AWS Secrets Manager, HashiCorp Vault, SSM Parameter Store).
- Store CI/CD secrets in the platform’s secure vault (e.g., GitHub Actions secrets).
- Template configs with placeholders and inject secrets at deploy/runtime.

## Example Config Placeholders
- AWS: `YOUR_AWS_ACCESS_KEY_ID_HERE`, `YOUR_AWS_SECRET_ACCESS_KEY_HERE`
- Tokens: `YOUR_API_TOKEN_HERE`
- Passwords: `YOUR_PASSWORD_HERE`
- IPs/CIDRs: `10.0.0.x/24` or `xxx.xxx.xxx.xxx/32`
- Emails: `user@example.com`

## Validation Checklist
- Run `terraform validate` and `terraform fmt` before committing IaC changes.
- Run `shellcheck` on scripts; avoid echoing secrets.
- Scan for secrets before pushing: `git secrets --scan` or `trufflehog filesystem .`

## Reporting Issues
If you notice exposed secrets or security issues, rotate the credential immediately and replace it with a placeholder. Document mitigations in the commit or PR.

