#!/bin/bash

set -euxo pipefail

# Update packages
apt-get update -y

# Install Java 21 and dependencies
apt-get install -y fontconfig openjdk-21-jre curl wget gnupg

# Verify Java
java -version

# Add Jenkins repository key
install -d -m 0755 /etc/apt/keyrings

curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key \
  -o /etc/apt/keyrings/jenkins-keyring.asc

chmod 644 /etc/apt/keyrings/jenkins-keyring.asc

# Add Jenkins repository
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  > /etc/apt/sources.list.d/jenkins.list

# Install Jenkins
apt-get update -y
apt-get install -y jenkins

# Enable and start Jenkins
systemctl enable jenkins
systemctl start jenkins

# Wait for Jenkins to start
for i in {1..30}; do
  if systemctl is-active --quiet jenkins; then
    break
  fi
  sleep 10
done

# Record installation status
systemctl status jenkins --no-pager
