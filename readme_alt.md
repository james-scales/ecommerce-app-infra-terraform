## GCP E-Commerce Web App (Terraform Deployment)

### Overview
This project provisions a mock e-commerce web application on Google Cloud Platform using Terraform. It demonstrates scalable infrastructure design with modular components including Compute Engine, Cloud SQL, Cloud Storage, and HTTP(S) Load Balancing.

### Caution
This setup is for testing purposes only
---

### Architecture

- **Frontend**: Static assets served via Cloud Storage (optional CDN)
- **Backend**: Auto-scaled Compute Engine instances behind a load balancer
- **Database**: Cloud SQL (PostgreSQL) with private IP access
- **Media Storage**: Cloud Storage bucket for product images
- **Networking**: Custom VPC, subnet, firewall rules, Private Google Access
- **IAM**: Role bindings for secure service account access
- **Security**: HTTPS support with SSL termination

---

### Terraform Structure

```plaintext
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── scripts/
│   └── startup.sh
├── modules/
│   ├── network/
│   ├── compute/
│   ├── cloud_sql/
│   ├── storage/
│   ├── load_balancer/
│   └── iam/
```

---

### Deployment Steps

1. **Configure Variables**  
   Configure `terraform/terraform.tfvars` with your project ID, region, and service account email.

2. **Initialize Terraform**  
   ```bash
   terraform init
   ```

3. **Preview Changes**  
   ```bash
   terraform plan
   ```

4. **Apply Infrastructure**  
   ```bash
   terraform apply
   ```

5. **Access App**  
   Visit the IP output from `load_balancer_ip` to test the frontend.

---

### Security Notes

- IAM roles are scoped to least privilege for Cloud SQL, Storage, and Logging.
- HTTPS is enabled via SSL certificate (self-signed or managed). - *** Currently not configured ***
- Private Google Access ensures secure API calls from internal IPs.

---

### Outputs

| Output | Description |
|--------|-------------|
| `load_balancer_ip` | Public IP of the HTTP(S) Load Balancer |
| `cloud_sql_connection` | Connection string for Cloud SQL Proxy |
| `storage_bucket_url` | Public URL for product image bucket |

---

### Health Check Endpoint

Ensure your app responds to `/health` with `200 OK` for load balancer and auto-healing to work properly.

---

### Current Limitiations

- There are several dependancies where if for example Health Check takes to long to deploy Load Balancer backend will fail to create even with explicit dependancy
- VPC resources, service networking connection and static IP does not destroy through workflow. In turn VPC is not destroyed. Need further investigation

### Future Enhancements

- Containerize backend with Cloud Run or GKE
- Add Firebase Authentication or Identity Platform
- Integrate payment gateway (mocked)
- CI/CD pipeline with Cloud Build

