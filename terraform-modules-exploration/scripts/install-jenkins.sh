#!/usr/bin/env bash
set -euo pipefail

exec > /var/log/jenkins-bootstrap.log 2>&1

echo "Starting Jenkins & Java installation on $(hostname) at $(date -u)"
apt-get update -y
apt-get install -y fontconfig openjdk-17-jre curl gnupg

curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | tee   /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]   https://pkg.jenkins.io/debian-stable binary/ | tee   /etc/apt/sources.list.d/jenkins.list > /dev/null

apt-get update -y
apt-get install -y jenkins
systemctl enable --now jenkins
echo "Jenkins bootstrap complete."
