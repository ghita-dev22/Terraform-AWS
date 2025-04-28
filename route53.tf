# Create Route 53 Hosted Zone if requested
resource "aws_route53_zone" "main" {
  count = var.create_route53_record ? 1 : 0
  name = var.domain_name

  tags = {
    Name = "${var.domain_name}-zone"
  }
}

# Create Route 53 A record for the root domain
resource "aws_route53_record" "wordpress" {
  count   = var.create_route53_record ? 1 : 0
  zone_id = aws_route53_zone.main[0].zone_id
  name    = var.domain_name
  type    = "A"
  ttl     = "300"
  records = [aws_eip.wordpress_eip.public_ip]
}

# Create Route 53 A record for www
resource "aws_route53_record" "www" {
  count   = var.create_route53_record ? 1 : 0
  zone_id = aws_route53_zone.main[0].zone_id
  name    = "www.${var.domain_name}"
  type    = "A"
  ttl     = "300"
  records = [aws_eip.wordpress_eip.public_ip]
} 