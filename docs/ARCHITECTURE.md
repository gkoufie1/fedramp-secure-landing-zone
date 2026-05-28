# Architecture

## Goal

Build a secure AWS landing zone foundation suitable for regulated workloads and portfolio demonstration.

## Security design principles

1. Centralized audit logging
2. Encryption by default
3. Least privilege IAM
4. No public administrative access
5. Continuous compliance monitoring
6. Immutable logging patterns
7. Infrastructure as Code
8. Automated security checks in CI/CD

## High-level architecture

```text
GitHub Actions
   |
   | Terraform validate/scan/plan
   v
AWS Account
   |
   +-- VPC
   |   +-- Public subnets
   |   +-- Private subnets
   |   +-- Optional NAT gateway
   |
   +-- Security services
   |   +-- CloudTrail
   |   +-- AWS Config
   |   +-- GuardDuty
   |   +-- Security Hub
   |   +-- IAM Access Analyzer
   |
   +-- Logging
   |   +-- S3 log archive bucket
   |   +-- KMS encryption
   |   +-- Lifecycle retention
   |
   +-- IAM
       +-- Admin role
       +-- Operator role
       +-- Read-only auditor role
```

## Production extension

For a real enterprise environment, split this into multiple AWS accounts:

```text
Management Account
Security Account
Log Archive Account
Shared Services Account
Dev Account
Stage Account
Production Account
```

This repo starts with a deployable single-account version so it can be built safely from an EC2 lab host.
