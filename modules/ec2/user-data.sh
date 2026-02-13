#!/bin/bash
yum update -y

# Install Nginx + PHP + MySQL client
amazon-linux-extras enable php8.0
yum clean metadata

yum install -y nginx php php-fpm php-mysqlnd wget

# Start services
systemctl start nginx
systemctl enable nginx

systemctl start php-fpm
systemctl enable php-fpm

# Configure Nginx to work with PHP
cat > /etc/nginx/conf.d/wordpress.conf <<EOF
server {
    listen 80;
    server_name _;

    root /usr/share/nginx/html;
    index index.php index.html;

    location / {
        try_files \$uri \$uri/ /index.php?\$args;
    }

    location ~ \.php$ {
        include fastcgi_params;
        fastcgi_pass unix:/run/php-fpm/www.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME \$document_root\$fastcgi_script_name;
    }
}
EOF

# Install WordPress
cd /usr/share/nginx/html

wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz

mv wordpress blog

chown -R nginx:nginx /usr/share/nginx/html
chmod -R 755 /usr/share/nginx/html

# Restart services
systemctl restart php-fpm
systemctl restart nginx
