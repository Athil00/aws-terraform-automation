
#!/bin/bash

# Update package lists
apt-get update -y

# Install Nginx
apt-get install -y nginx

# Start and enable Nginx
systemctl start nginx
systemctl enable nginx

# Create custom landing page
cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Terraform AWS Automation</title>
</head>
<body>
    <h1>Welcome to My AWS Terraform Project!</h1>
    <p>This web server was deployed automatically using Terraform.</p>
</body>
</html>
EOF
