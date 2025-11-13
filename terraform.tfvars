# AWS region
aws_region = "us-west-2"

# Database credentials
# db_username = "admin"
db_username = "root"
# ATTENTION: Remplacez par un mot de passe FORT et ne le committez pas dans un dépôt public !
# db_password = "YourStrongPasswordHere" # Remplacé par un mot de passe vide (NON RECOMMANDÉ)
db_password = "insecurepassword" # Placeholder requis par l'ancien provider

# EC2 configuration (AMI et Key Pair sont gérés automatiquement)

# Domain configuration
domain_name = "soscreatech.com"
create_route53_record = true

# SSH Public Key provided by the user
user_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCEldhTI4YiHRbypmj/0Ixc7x5De1IYB7+tVSVd5cD8ACR7rppeCRB2LkZslcrd/DCrH8ZGCE0zae5c55jgyJoTeaEMqtK+3OZ4/pWBFuwJ68b6ngNcuA08sD4C3gzse/HZIaOOYPorx0mF2cKuUb1uvmSU+O5S2A1IF53NVWj8MHjcUyuvbSHOBOglWNZSF9v0O4wBxg0iUCipviD+q4yNGQ0PX9/gmLhrfE7UORZRSIqWm4UCLsvVihJraya2btGRMCJwUerg1n1gdURagFPMgrAYaANlsAuV9GvXQEiIw6yC33zNPMgDJ53RGnBfwPwbddL4T0CnqPXvudE+KThT rsa-key-20250426"