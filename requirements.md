## GCP E-Commerce Web Application

### 1. Project Overview
Build an e-commerce web application hosted on Google Cloud Platform (GCP), deployed and managed entirely via Terraform. The application will simulate core e-commerce functions including product browsing, image storage, user authentication, and transactional data handling.

---

### 2. Architecture Components

| Layer | Service | Purpose |
|------|---------|---------|
| Frontend | Cloud Storage (Static Hosting) | Serve HTML/CSS/JS assets |
| Backend | Google Compute Engine (GCE) | Host dynamic application logic |
| Load Balancing | HTTP(S) Load Balancer | Distribute traffic across GCE instances |
| Database | Cloud SQL (PostgreSQL) | Store transactional data (orders, users, products) |
| Media Storage | Cloud Storage | Store product images and uploads |
| Networking | VPC, Subnets, Firewall Rules | Secure and isolate resources |
| IAM | Service Accounts & Roles | Control access to GCP services |

---

### 3. Functional Requirements

#### 3.1 Frontend
- Serve static content from Cloud Storage
- Optional CDN integration for performance

#### 3.2 Backend
- RESTful API hosted on GCE instances
- Auto-scaling via Managed Instance Groups
- Health checks and startup scripts

#### 3.3 Load Balancer
- Global HTTP(S) Load Balancer
- URL mapping to backend services
- SSL termination

#### 3.4 Database
- Cloud SQL instance with private IP
- Terraform-managed user and database creation
- Connection pooling via Cloud SQL Proxy or direct VPC access

#### 3.5 Storage
- Public bucket for product images
- Lifecycle rules for cleanup
- IAM roles for read/write access

---

### 4. Non-Functional Requirements

- **Security**: IAM roles, firewall rules, HTTPS enforcement
- **Scalability**: Instance groups, load balancing
- **Observability**: Cloud Monitoring and Logging
- **Modularity**: Terraform modules for each component
- **Cost Awareness**: Use cost-effective instance types and storage classes

---

### 5. Terraform Structure

```plaintext
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── modules/
│   ├── network/
│   ├── compute/
│   ├── load_balancer/
│   ├── cloud_sql/
│   ├── storage/
│   └── iam/
```

---

### 6. Testing & Validation

- Manual validation via browser and curl
- Terraform `plan` and `apply` checks
- Cloud Console inspection for resource health

---

### 7. Future Enhancements

- Firebase Authentication or Identity Platform
- Payment gateway integration (mocked)
- Containerization with Cloud Run or GKE
- CI/CD pipeline with Cloud Build
