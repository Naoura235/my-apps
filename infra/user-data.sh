#!/bin/bash
# Runs once at first boot, as root
dnf update -y
dnf install -y docker
systemctl enable --now docker
usermod -aG docker ec2-user
