# hotel-booking-infra
assessment
# DevOps Assessment: Terraform + Database Reliability

## Project Overview

This repository contains a sample DevOps solution that demonstrates:

* AWS infrastructure design using Terraform
* Environment-specific Terraform configuration (dev and prod)
* Local PostgreSQL database using Docker Compose
* Database schema migration
* Seed data generation
* Database query optimization using indexes
* Database backup and restore using shell scripts
* GitHub Actions workflow for Terraform validation

> **Note:** This project is intended for infrastructure design and validation. AWS resources are **not deployed**. Terraform is validated using `fmt`, `init`, `validate`, and `plan`.

---

# Project Structure

```text
hotel-booking-infra/
│
├── README.md
│
├── infra/
│   ├── modules/
│   │   ├── network/
│   │   ├── ecs/
│   │   └── rds/
│   │
│   └── envs/
│       ├── dev/
│       └── prod/
│
├── database/
│   ├── docker-compose.yml
│   ├── migrations/
│   │   └── 001_schema.sql
│   ├── seed/
│   │   └── seed.sql
│   └── indexes/
│       └── indexes.sql
│
├── scripts/
│   ├── backup.sh
│   └── restore.sh
│
└── .github/
    └── workflows/
        └── terraform.yml
```

---

# Prerequisites

Install the following tools before running the project:

* Terraform (v1.5 or later)
* Docker
* Docker Compose
* Git
* PostgreSQL client (`psql`)

---

# Terraform Infrastructure

The infrastructure is designed as:

```
Internet
    │
    ▼
Application Load Balancer
    │
    ▼
ECS Fargate
    │
    ▼
Private MySQL RDS
```

Infrastructure includes:

* VPC
* Public and Private Subnets
* Internet Gateway
* Application Load Balancer
* ECS Cluster
* ECS Task Definition
* ECS Service
* MySQL RDS
* Security Groups

The RDS instance is private and only accessible from the ECS security group.

---

# Terraform Environments

Two environments are provided.

## Development

* RDS Instance: `db.t3.micro`
* ECS CPU: `256`
* ECS Memory: `512`
* Desired Tasks: `1`
* Backup Retention: `3 days`
* Deletion Protection: `false`

## Production

* RDS Instance: `db.t3.small`
* ECS CPU: `1024`
* ECS Memory: `2048`
* Desired Tasks: `3`
* Backup Retention: `30 days`
* Deletion Protection: `true`

---

# Terraform Commands

Navigate to the desired environment.

Example:

```bash
cd infra/envs/dev
```

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt -recursive
```

Validate the configuration:

```bash
terraform validate
```

Generate an execution plan:

```bash
terraform plan -refresh=false
```

---

# Local Database Setup

Start PostgreSQL using Docker Compose.

```bash
cd database

docker compose up -d
```

Verify the container:

```bash
docker ps
```

---

# Database Migration

Create the required tables.

```bash
psql -U admin -d hoteldb -f migrations/001_schema.sql
```

The following tables are created:

* hotel_bookings
* booking_events

---

# Seed Data

Populate the database with sample records.

```bash
psql -U admin -d hoteldb -f seed/seed.sql
```

The seed script creates:

* 100 hotel bookings
* Multiple organizations
* Multiple cities
* Multiple booking statuses
* Booking events for sample bookings

---

# Query Optimization

The following query is optimized:

```sql
SELECT org_id,
       status,
       COUNT(*),
       SUM(amount)
FROM hotel_bookings
WHERE city = 'delhi'
  AND created_at >= NOW() - INTERVAL '30 days'
GROUP BY org_id, status;
```

Indexes added:

```sql
CREATE INDEX idx_city_created
ON hotel_bookings(city, created_at);

CREATE INDEX idx_org_status
ON hotel_bookings(org_id, status);
```

### Reason

* `idx_city_created` improves filtering on `city` and `created_at`.
* `idx_org_status` improves grouping by `org_id` and `status`.

These indexes reduce table scans and improve query performance.

---

# Backup

Create a timestamped database backup.

```bash
chmod +x scripts/backup.sh

./scripts/backup.sh
```

A backup file is created inside the `backups/` directory.

Example:

```
backups/backup_2026-07-08_10-30-45.sql
```

---

# Restore

Restore a backup into the local database.

```bash
chmod +x scripts/restore.sh

./scripts/restore.sh backups/backup_YYYY-MM-DD_HH-MM-SS.sql
```

---

# Verify Restore

After restoring, connect to PostgreSQL and verify the data.

Example:

```sql
SELECT COUNT(*) FROM hotel_bookings;

SELECT COUNT(*) FROM booking_events;
```

The tables should contain the same records that were present before the backup.

---

# GitHub Actions

The repository includes a GitHub Actions workflow that automatically runs on Pull Requests.

The workflow performs:

* `terraform fmt`
* `terraform init`
* `terraform validate`
* `terraform plan`

This validates the Terraform configuration without deploying AWS resources.

---

# Submission Checklist

* Terraform Infrastructure
* Network, ECS and RDS Modules
* Development and Production Environments
* Docker Compose Database
* SQL Migration
* Seed Data
* Query Optimization
* Backup Script
* Restore Script
* GitHub Actions Workflow
* README Documentation
