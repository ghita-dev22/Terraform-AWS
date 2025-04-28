# variable "inbound_port_production_ec2"{
#     type =list(any)
#     default =[22,80,443]
#     description ="port entrant autorisé sur l'instance de production"   

# }
# variable "db_name"{
#     type = string
#     default = "wordpress2"

# }
# variable "db_user"{
#     type = string
#     default ="root"
# }

# variable "db_password"{
#     type = string
#     default =""
# }
# variable "instance_type"{
#     type = string
#     default ="t2.micro"
# }
# variable "ami"{
#     type = string
#     default ="ami-08116b9957a259459"

# }
# variable "key_name"{
#     type = string
#     default =""
# }
# variable "availability_zone"{
#     type = list(string)
#     default = [""]
# }
# variable "vpc_cidr"{
#     type = string
#     default = ""
# }
# variable "subnet_cidrs"{
#     type =list(string)
#     description = "List of all cidr for subnet"
#     default =[""]
# }
# variable "target_application_port"{
#     type =string
#     default = "80"
# }
variable "aws_region" {
  description = "AWS region to deploy resources"
  default     = "eu-west-2"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  default     = "10.0.0.0/16"
}

variable "subnet_cidrs" {
  description = "CIDR blocks for subnets"
  type        = map(string)
  default     = {
    public_subnet_a  = "10.0.3.0/24"  # Public subnet in AZ a
    private_subnet_b = "10.0.2.0/24"  # Private subnet in AZ b
    private_subnet_c = "10.0.4.0/24"  # Private subnet in AZ c
  }
}

variable "db_username" {
  description = "Username for the RDS database"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Password for the RDS database"
  type        = string
  sensitive   = true
}

variable "domain_name" {
  description = "Domain name for the WordPress site (e.g., example.com)"
  type        = string
}

variable "create_route53_record" {
  description = "Whether to create a Route 53 hosted zone and records"
  type        = bool
  default     = true
}

variable "user_ssh_public_key" {
  description = "The public SSH key provided by the user to access the EC2 instance."
  type        = string
}

variable "inbound_port_production_ec2" {
  description = "List of inbound ports for production EC2 security group"
  type        = list(number)
  default     = [22, 80, 443]
}
