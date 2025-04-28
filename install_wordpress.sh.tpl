#!/bin/bash

# Update package lists
apt-get update -y

# Install Apache web server
apt-get install -y apache2

# Install PHP and required modules
apt-get install -y php php-mysql php-curl php-gd php-mbstring php-xml php-xmlrpc php-soap php-intl php-zip

# Start and enable Apache
systemctl start apache2
systemctl enable apache2

# Install MySQL client
apt-get install -y mysql-client

# Download WordPress
cd /tmp
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz

# Copy WordPress files to Apache document root
cp -R /tmp/wordpress/* /var/www/html/

# Set the proper permissions
chown -R www-data:www-data /var/www/html/
chmod -R 755 /var/www/html/

# Create wp-config.php
cat > /var/www/html/wp-config.php << EOF
<?php
define('DB_NAME', '${db_name}');
define('DB_USER', '${db_username}');
define('DB_PASSWORD', '${db_password}');
define('DB_HOST', '${db_host}');
define('DB_CHARSET', 'utf8');
define('DB_COLLATE', '');

define('AUTH_KEY',         '${wp_auth_key}');
define('SECURE_AUTH_KEY',  '${wp_secure_auth_key}');
define('LOGGED_IN_KEY',    '${wp_logged_in_key}');
define('NONCE_KEY',        '${wp_nonce_key}');
define('AUTH_SALT',        '${wp_auth_salt}');
define('SECURE_AUTH_SALT', '${wp_secure_auth_salt}');
define('LOGGED_IN_SALT',   '${wp_logged_in_salt}');
define('NONCE_SALT',       '${wp_nonce_salt}');

\$table_prefix = 'wp_';

define('WP_DEBUG', false);

if ( ! defined( 'ABSPATH' ) ) {
    define( 'ABSPATH', __DIR__ . '/' );
}

require_once ABSPATH . 'wp-settings.php';
EOF

# Remove default index.html if it exists
rm -f /var/www/html/index.html

# Restart Apache
systemctl restart apache2

# Install Let's Encrypt (Certbot)
apt-get update -y
apt-get install -y certbot python3-certbot-apache

# Obtain and install SSL certificate (non-interactive)
# Make sure DNS records are propagated before this step runs successfully
# It might require waiting a few minutes after EC2 instance creation

# Add a sleep to allow DNS propagation (adjust time if needed)
sleep 60

certbot --apache -n --agree-tos --email admin@${domain_name} -d ${domain_name} -d www.${domain_name} --redirect

# Certbot should automatically reload Apache after successful installation
# but we can add a restart just in case
systemctl restart apache2

echo "WordPress installation and Let's Encrypt configuration complete." 