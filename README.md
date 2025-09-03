# DevOps Code Challenge

Welcome to the DevOps coding challenge! You'll be working on two Terraform-based
infrastructure problems that test your understanding of cloud messaging patterns
and identity management.

## Setup Instructions

1. Choose either **Challenge A** or **Challenge B** (or both if time allows)
2. Navigate to the challenge folder and implement the required functionality
3. Test your solution using the provided commands
4. Be prepared to discuss your implementation and potential improvements

## Challenge A — SNS fan-out with per-domain queues

### Goal

Create a reusable Terraform module that models a messaging setup with:

- One **SNS topic** (logical name only)
- One **SQS queue per domain** with a DLQ (redrive to `<queue>-dlq`)
- A **subscription** from the SNS topic to each queue
- A **queue access policy** that allows **only** the SNS topic to send messages

### Constraints

- **No AWS apply** - we're working offline
- Compose policies with `aws_iam_policy_document` and output as JSON
- Focus on **correct ARNs, policies, and wiring**

### Required Inputs

- `topic_name` (string)
- `domains` (list(string)) — e.g. `["billing","catalog","search"]`
- `region` (string, default `"us-east-1"`)
- `account_id` (string) — used to compose ARNs

### Required Outputs

- `topic_arn` (string) — `arn:aws:sns:<region>:<account_id>:<topic_name>`
- `queues` (map(object)) keyed by domain with:
  - `queue_arn` (string)
  - `dlq_arn` (string)
  - `policy_json` (string) — queue policy allowing `sns:Publish` only from
    `topic_arn`
- `subscriptions` (map(string)) — domain → expected subscription endpoint ARN
  (the queue ARN)

### Quality Requirements

- No hard-coding; use `for_each`, `locals`, and formatted strings
- Keep IAM policy **least-privilege** (only `sns:Publish` from the exact
  `topic_arn`)
- Must pass `terraform fmt -check`, `terraform validate`, `terraform test`

### How to Test

```bash
cd messaging-sns-sqs/module
terraform init
terraform fmt -check
terraform validate
terraform test
```

---

## Challenge B — Azure AD B2C service-to-service: app registration pack

### Goal

Build a Terraform module that outputs **two app registration manifests** per
domain for **service-to-service** auth in an Azure AD **B2C** tenant:

**Resource API App** (the service being called):

- **Application ID URI** pattern: `api://<tenant_host>/<domain>`
- **App roles**: `Domain.Reader`, `Domain.Writer`
- **Exposed scope**: `Domain.Read`

**Client App** (the caller) for **client credentials**:

- Declares **requiredResourceAccess** mapping to the API's scope/roles
- Placeholder for a **client secret** (not generated—just metadata)

### Required Inputs

- `tenant_host` (string) — e.g. `contoso-b2c.b2clogin.com` (used in `api://`
  URI)
- `domains` (list(string)) — e.g. `["billing","catalog"]`
- `app_prefix` (string, default `"svc"`) — generate names like
  `"svc-billing-api"`, `"svc-billing-client"`

### Required Outputs

- `apps` (map(object)) keyed by domain with:
  - `api_manifest_json` (string)
  - `client_manifest_json` (string)
  - `application_id_uri` (string) — `api://<tenant_host>/<domain>`
  - `roles` (list(string)) — for convenience:
    `["Domain.Reader","Domain.Writer"]`

### Important Notes

- Keep GUIDs deterministic for testability: generate pseudo GUIDs from `md5()`
  of predictable strings and format as UUIDs
- Follow AAD manifest schema for `appRoles`, `oauth2PermissionScopes`, and
  `requiredResourceAccess`
- This is a spec generation exercise - focus on correct structure, not live
  Azure deployment

### How to Test

```bash
cd b2c-s2s-apps/module
terraform init
terraform fmt -check
terraform validate
terraform test
```

---

## Success Criteria

Your implementation should:

1. ✅ Pass all automated tests (`terraform test`)
2. ✅ Follow Terraform best practices (proper use of locals, for_each, etc.)
3. ✅ Demonstrate understanding of security concepts (least-privilege, proper
   auth flows)
4. ✅ Be production-ready (no hardcoding, proper error handling)

## Discussion Topics

Be prepared to discuss:

- **Challenge A**: DLQ redrive policies, CloudWatch monitoring, cross-region
  considerations
- **Challenge B**: JWT validation, secret rotation, migration to `azuread`
  provider, RBAC design
- Both: How would you deploy this in a real environment? What additional
  considerations exist?

Good luck! Focus on clean, secure, and testable code.
