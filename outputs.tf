output "wordpress_public_ip" {
  description = "Public IP address of the WordPress EC2 instance"
  value       = aws_eip.wordpress_eip.public_ip
}

output "wordpress_url" {
  description = "URL to access WordPress"
  value       = "https://${var.domain_name}"
}

output "www_wordpress_url" {
  description = "URL to access WordPress with www prefix"
  value       = "https://www.${var.domain_name}"
}

output "database_endpoint" {
  description = "Endpoint for the WordPress database"
  value       = aws_db_instance.wordpress_db.endpoint
  sensitive   = true
}

output "route53_zone_nameservers" {
  description = "Nameservers for the created Route 53 Hosted Zone. Configure these at your domain registrar."
  value       = var.create_route53_record ? aws_route53_zone.main[0].name_servers : []
}