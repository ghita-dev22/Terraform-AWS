# data "aws_ami" "ubuntu" {
#   most_recent = true
#
#   filter {
#     name   = "name"
#     # values = ["ubuntu/images/hvm-ssd/ubuntu-noble-24.04-amd64-server-*"] # New: 24.04 (Not found)
#     # values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"] # Stable: 22.04
#   }
#
#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
#
#   owners = ["099720109477"] # Canonical's owner ID
# }

# Restoring dynamic AMI search for Ubuntu 22.04 LTS (more reliable)
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"] # Using stable 22.04 filter
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical's owner ID
}

# Create TLS key pair (REMOVED - Using user-provided key)
# resource "tls_private_key" "ssh_key" {
#   algorithm = "RSA"
#   rsa_bits  = 4096
# }

# Create AWS key pair resource using the user's public key
resource "aws_key_pair" "user_key" { # Renamed resource for clarity
  # key_name   = "wordpress-key-${random_id.instance_id.hex}" # Using a simpler name
  key_name   = "wordpress-user-key"
  public_key = var.user_ssh_public_key
}

# Generate a random ID for uniqueness (REMOVED - No longer needed for key name)
# resource "random_id" "instance_id" {
#   byte_length = 8
# }

# Create an EC2 instance for WordPress
resource "aws_instance" "wordpress_instance" {
  # ami                    = "ami-08b20a9e8059b0883" # Fixed ID was invalid
  ami                    = data.aws_ami.ubuntu.id # Using dynamic lookup for Ubuntu 22.04
  instance_type          = "t2.micro"
  # key_name               = aws_key_pair.generated_key.key_name # Using renamed resource
  key_name               = aws_key_pair.user_key.key_name
  vpc_security_group_ids = [aws_security_group.wordpress_sg.id]
  subnet_id              = aws_subnet.subnet_a.id
  user_data = templatefile("${path.module}/install_wordpress.sh.tpl", {
    db_name             = "wordpress2"
    db_username         = var.db_username
    db_password         = var.db_password
    db_host             = aws_db_instance.wordpress_db.endpoint
    wp_auth_key         = random_string.auth_key.result
    wp_secure_auth_key  = random_string.secure_auth_key.result
    wp_logged_in_key    = random_string.logged_in_key.result
    wp_nonce_key        = random_string.nonce_key.result
    wp_auth_salt        = random_string.auth_salt.result
    wp_secure_auth_salt = random_string.secure_auth_salt.result
    wp_logged_in_salt   = random_string.logged_in_salt.result
    wp_nonce_salt       = random_string.nonce_salt.result
    domain_name         = var.domain_name # Pass domain name for Certbot
  })
  
  tags = {
    Name = "WordPress Server"
  }

  depends_on = [aws_db_instance.wordpress_db]
}

# Create an Elastic IP for the EC2 instance
resource "aws_eip" "wordpress_eip" {
  instance = aws_instance.wordpress_instance.id
  vpc      = true
  
  tags = {
    Name = "WordPress EIP"
  }
}

