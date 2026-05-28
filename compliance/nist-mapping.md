# NIST 800-53 / FedRAMP-Style Control Mapping

| Control Family | Example Control | Implementation |
|---|---|---|
| AC - Access Control | Least privilege | IAM roles and scoped policies |
| AU - Audit and Accountability | Audit events | CloudTrail and AWS Config |
| CM - Configuration Management | Baseline configuration | Terraform modules and CI checks |
| IA - Identification and Authentication | MFA/password standards | IAM password policy; SSO recommended |
| SC - System and Communications Protection | Encryption | KMS for logs and sensitive resources |
| SI - System and Information Integrity | Vulnerability/threat detection | GuardDuty, Security Hub, Inspector-ready design |
| IR - Incident Response | Response procedures | Runbooks in `/runbooks` |
| CP - Contingency Planning | Backup/recovery | S3 versioning and lifecycle foundations |

This document is for portfolio demonstration and is not an official compliance attestation.
