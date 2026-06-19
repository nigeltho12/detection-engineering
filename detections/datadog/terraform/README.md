# Datadog Detection as Code

Datadog Cloud SIEM detection rules expressed as Terraform, so detection content is version-controlled, reviewed through pull requests, and validated in CI.

## Use

Credentials are provided through environment variables and are never committed:

    export DD_API_KEY=...
    export DD_APP_KEY=...
    terraform init
    terraform plan
    terraform apply

CI runs terraform fmt and validate on every push. The queries here are generalized templates; attribute paths must be confirmed against the actual ingested log schema before use.
