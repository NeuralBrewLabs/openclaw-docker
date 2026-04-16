#!/bin/bash
if [ -z "$SECRET_KEY" ]; then echo "Error: SECRET_KEY not provided"; exit 1; fi

# Decrypt credentials in memory/runtime only
echo "Decrypting configuration..."
openssl enc -d -aes-256-cbc -salt -pbkdf2 -iter 100000 -in /app/data/secrets.enc -k "$SECRET_KEY" | tar -xz -C /root/.openclaw

if [ $? -ne 0 ]; then
    echo "Decryption failed! Check your password."
    exit 1
fi

# Hardening: Disable mDNS
export OPENCLAW_DISABLE_BONJOUR=1

# Install security skills
mkdir -p /app/skills
npx -y openclaw install skillguard || echo "Warning: SkillGuard install failed"
npx -y openclaw install prompt-guard || echo "Warning: PromptGuard install failed"

# Start Gateway
echo "Starting OpenClaw in Sandbox..."
# exec openclaw gateway
exec openclaw gateway run