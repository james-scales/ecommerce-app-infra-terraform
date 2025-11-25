### Project Init
#### ***Project Details***
<p> This project will be used as a pilot for a demo Retail E-Commerce we application that was hosted via a third-party web hosting platform. Our clients wants to have full control over this web app and has hired us to migrate this application to Google Cloud Platform.

#### ***Infrastructure Details***
<p>Frontend</p>
• Static assets including HTML, CSS, & JS served via Google Cloud Storage.
<br>
<br>
• Use of Cloud CDN for fast, global delivery
<hr>

<p>Backend</p>
• Google Compute Engine instances running web app
<br>
<br>
• Managed via Instance Groups for autoscaling
<br>
<br>
• HTTP(S) Load Balancer to distribute traffic across GCE instances
<hr>
<p>Database</p>
• Cloud SQL (PostgreSQL or MySQL) for transactional data
<br>
<br>
• Private IP access from GCE instances via VPC peering
<hr>
<p>Media Storage</p>
• Product images and uploads stored in Cloud Storage buckets
<hr>
<p>Networking & Security</p>
• VPC with subnets for frontend/backend
<br>
<br>
• Firewall rules for HTTP(S), SSH, and DB access
<br>
<br>
• IAM roles for least-privilege access

---
## Architecture Diagram

![alt text](architecture-diagram-1.JPG)
