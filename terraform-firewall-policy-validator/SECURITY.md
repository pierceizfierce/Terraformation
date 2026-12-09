# Security

Terraform plan JSON can expose plaintext secrets, including values marked sensitive. Only process approved, trusted plan files locally or in a protected CI environment. Never upload real plans, state, tfvars, credentials or provider debug logs to a public repository. Use restricted file permissions, encrypt storage and apply retention policies. The gitignore is a convenience, not a security boundary.

The validator does not invoke Terraform, contact cloud APIs, need credentials, modify state, apply plans or upload findings. It ignores irrelevant masks, marks unknown or sensitive policy-relevant values UNKNOWN, and emits fixed diagnostic messages rather than dumping raw policy values. Resource instance indices are redacted; module and resource labels can still contain identifiers. Review all reports before sharing. Output files are exclusive-create and never overwrite existing files. The fixture generator overwrites only its two synthetic examples.

Treat inputs as untrusted data, not executable code. The script parses JSON and does not evaluate Terraform expressions or invoke shell commands. Large files can consume memory; use an appropriate controlled runner and input size limit in production.

A finding is a candidate for review rather than proof of internet exposure or a confirmed incident. Confirm effective policies, dependencies, routes, actual targets and approved security exceptions before making a change. The CI workflow does not deploy or publish artifacts. Do not use privileged CI credentials for untrusted code changes.

Report issues privately to the maintainer with sanitized examples.
