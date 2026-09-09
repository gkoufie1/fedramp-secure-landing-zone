# SCP Examples

These are illustrative Service Control Policy documents, not something Terraform in this
repo attaches automatically. They are meant to be attached at the AWS Organizations OU
level by hand (or by a separate org-management Terraform config) once you have a real
deployment/automation role to exempt.

## `aws:PrincipalArn` placeholder

Both policies deny their guarded actions to everyone **except** principals matching
`REPLACE_WITH_YOUR_TERRAFORM_DEPLOYMENT_ROLE`. Without that carve-out, an unconditional
deny on `s3:PutBucketPublicAccessBlock` or `cloudtrail:UpdateTrail` would also block your
own CI/CD or Terraform role from managing these resources — including the very
`aws_s3_bucket_public_access_block` and `aws_cloudtrail` resources this repo creates.

Before attaching either policy, replace the placeholder with the actual role name your
pipeline assumes (e.g. `role/github-actions-deploy` or `role/OrganizationAccountAccessRole`).
