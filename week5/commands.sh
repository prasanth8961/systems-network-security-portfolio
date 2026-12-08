#!/bin/bash
# Week 5 — TLS Encryption and Secure Web Server on ops-01

# 1. Generate a self-signed TLS certificate
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/ssl/private/ops-01-selfsigned.key \
    -out /etc/ssl/certs/ops-01-selfsigned.crt \
    -subj "/C=GB/ST=London/L=London/O=Roehampton/CN=ops-01"

# 2. Deploy the Nginx HTTPS config
sudo cp nginx-https.conf /etc/nginx/sites-available/default
sudo nginx -t

# 3. Restart Nginx with TLS enabled
sudo systemctl restart nginx

# 4. Test HTTP-to-HTTPS redirect
curl -I http://localhost

# 5. Verify HTTPS and security headers
curl -kI https://localhost

# 6. Check certificate details
openssl x509 -in /etc/ssl/certs/ops-01-selfsigned.crt -noout -subject -dates
