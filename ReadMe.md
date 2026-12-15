https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance

### Modularization

Modularization pratice using terraform helps break terraform code into smaller, reusable and independent components called modules, which is best used in a rather than wring a one large configuration.
Modularization helps with:
1. Reusability: Write code once and reuse it across multiple environments.
2. Maintainability: Easier to update and troubleshoot infrastructure.
3. Organization: Keep related resources together.
4. Scalability: Add new infrastructure components without affecting everything.
5. Consistency: Use the same infrastructure configuration across Dev, Staging, and Production.

E.g

A. Root Modules

```
terraform-project/
│
├── main.tf
├── variables.tf
├── outputs.tf
└── providers.tf
```

B. Child Modules
```
terraform-project/
│
├── main.tf
├── variables.tf
├── outputs.tf
│
└── modules/
    ├── vpc/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── ec2/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── security-group/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```
### Terraform State File (terraform.tfstate)
A Terraform state file is a file Terraform uses to keep track of the infrastructure resources it manages.

In simple terms, Terraform's state file is like an inventory of your infrastructure. It records what Terraform has created, what exists, and the relationship between the Terraform configuration and real world resources.

### State Locking
State locking prevents multiple Terraform operations from modifying the same state simultaneously.

Imagine:
- Engineer A runs terraform apply.
- Engineer B also runs terraform apply at the same time

Without locking, concurrent changes could cause state corruption or inconsistent operations.

With state locking, Terraform locks the state while an operation is running and releases the lock afterward.

### What happens if you delete the state file?

If you delete terraform.tfstate:
- Terraform loses its record of the resources it manages.
- AWS resources do not automatically get deleted.
- Terraform may attempt to recreate resources because it no longer knows they exist.
- Duplicate infrastructure will be created.
State file can recovered by restoring a backup or importing existing resources using terraform import.

### Terraform Remote Backend
A remote backend in Terraform is a configuration that tells Terraform where to store its state file remotely instead of keeping it locally. It enables collaboration, centralized state management and state locking.

### S3 as a Terraform backend?

I would use S3 because it provides durable centralized storage, versioning, encryption and access control. It also supports native state locking through S3 lockfiles

### What happens if two engineers run Terraform Apply simultaneously?

State locking ensures that only one operation can acquire the lock at a time. The other operation must wait or fail to acquire the lock.