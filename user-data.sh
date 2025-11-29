#!/bin/bash
# Install and start nginx
set -e

# Update and install nginx
if command -v yum >/dev/null 2>&1; then
  yum update -y
  yum install -y nginx
  systemctl enable nginx
  systemctl start nginx
elif command -v apt-get >/dev/null 2>&1; then
  apt-get update -y
  apt-get install -y nginx
  systemctl enable nginx
  systemctl start nginx
fi

# Add a simple page
cat > /usr/share/nginx/html/index.html <<'EOF'
<html>
  <head><title>Terraform Deployed NGINX</title></head>
  <body>
    <h1>Terraform deployed NGINX</h1>
    <p>Instance: $(hostname)</p>
    <p>Public IP: $(curl -s http://169.254.169.254/latest/meta-data/public-ipv4 || echo "N/A")</p>
  </body>
</html>
EOF
