# Lab M4.04 - State Management Operations

## Overview
Practiced essential Terraform state management operations using S3 buckets as example resources.

## Architecture

```mermaid
graph TD
    A[main.tf] -->|terraform apply| B[terraform.tfstate]
    B -->|state list/show| C[Inspect]
    B -->|terraform import| D[Import existing resources]
    B -->|terraform plan| E[Detect drift]
    B -->|terraform state mv| F[Move/rename resources]
    B -->|terraform state rm| G[Remove without destroying]
```

## Operations Practiced

### 1. State Inspection
- `terraform state list` - List all resources
- `terraform state show` - View resource details

### 2. State Drift
- Modified bucket tags manually via AWS CLI
- Detected drift with `terraform plan`
- Fixed drift with `terraform apply`

### 3. Resource Movement
- Renamed `example1` to `primary` in state
- Used `terraform state mv` to prevent destroy/recreate
- Verified no changes with `terraform plan`

### 4. Resource Removal
- Removed `example2` from state with `terraform state rm`
- Verified bucket still exists in AWS
- Terraform no longer manages it

### 5. State Backup
- Pulled state to `state-backup.json`
- Used for recovery purposes

## Resources Created

| Resource | Bucket Name |
|----------|-------------|
| managed | dieciocho-state-ops-managed |
| primary (renamed from example1) | dieciocho-state-ops-example1 |
| example2 (removed from state) | dieciocho-state-ops-example2 |
| imported | dieciocho-state-ops-unmanaged |

## Safety Tips
- Always backup state before manual operations
- Use remote state with versioning
- Never manually edit state files in production
- Test state operations in non-production first