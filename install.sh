#!/bin/bash

echo "🚀 Installing Best UK Transport Portal..."

# Update system
apt update && apt upgrade -y

# Install curl, git, docker
apt install -y curl git docker.io docker-compose-plugin

# Add user to docker group
usermod -aG docker ubuntu

# Clone the portal repo
git clone https://github.com/bestuktransport/transport-portal.git /var/www/transport-portal

# Change to directory
cd /var/www/transport-portal

# Copy environment file
cp .env.example .env

# Generate random JWT secret
JWT_SECRET=$(openssl rand -base64 32)
sed -i "s|JWT_SECRET=.*|JWT_SECRET=$JWT_SECRET|" .env

# Start services
docker compose up -d --build

# Create admin user
docker exec transport-api npx prisma db seed

echo "✅ Portal installed! Admin user created."
echo "🌐 Access at: https://portal.bestuktransport.co.uk"
echo "👤 Login: admin@bestuktransport.ltd"
echo "🔑 Password: TempPass!2024"
