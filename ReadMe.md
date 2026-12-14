```https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance```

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