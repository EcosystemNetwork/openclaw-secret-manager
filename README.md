# OpenClaw Secret Manager 🛡️

A unified, secure secret management solution for OpenClaw that supports multiple backends with automated rotation and comprehensive audit logging.

## Features

- 🔐 **Multi-Backend Support**: 1Password, Bitwarden, and local age-encrypted storage
- 🔄 **Secret Rotation**: Automated rotation with configurable policies
- 📊 **Audit Logging**: Complete audit trail for credential access
- 🛡️ **Security First**: No secrets in logs, encrypted at rest
- 🔧 **Easy Integration**: Simple CLI interface for OpenClaw skills

## Quick Start

```bash
# Clone and install
git clone https://github.com/your-org/openclaw-secret-manager.git
cd openclaw-secret-manager
chmod +x openclaw-secret-manager

# Initialize
./openclaw-secret-manager init

# Store a secret
./openclaw-secret-manager set --key api/stripe --value "sk_live_..."

# Retrieve a secret
./openclaw-secret-manager get --key api/stripe

# Rotate a secret
./openclaw-secret-manager rotate --key api/stripe --generate
```

## Installation

### Prerequisites

```bash
# macOS
brew install 1password-cli bitwarden-cli age

# Linux (Debian/Ubuntu)
# 1Password: https://1password.com/downloads/command-line/
# Bitwarden: npm install -g @bitwarden/cli
# age: apt-get install age
```

### Setup

1. Copy to your OpenClaw skills directory:
```bash
cp -r openclaw-secret-manager ~/.openclaw/skills/
```

2. Initialize:
```bash
openclaw-secret-manager init
```

## Usage

### Backends

#### 1Password
```bash
# Authenticate in tmux (required by 1password skill)
tmux new-session -s 1p-auth -d
op signin

# Use 1Password backend
openclaw-secret-manager get --backend 1password --key op://vault/item/field
```

#### Bitwarden
```bash
# Login
bw login username@example.com
export BW_SESSION=$(bw unlock --raw)

# Use Bitwarden backend
openclaw-secret-manager get --backend bitwarden --key "item-id/password"
```

#### Local Encryption
```bash
# Generate encryption key (auto-created during init)
age-keygen -o ~/.config/openclaw-secret-manager/keys/master.key

# Use local backend (default)
openclaw-secret-manager set --key prod/db/password --value "secret"
openclaw-secret-manager get --key prod/db/password
```

### Secret Rotation

```bash
# Rotate with auto-generated password
openclaw-secret-manager rotate --key prod/db/password --generate --length 32

# Rotate with manual entry
openclaw-secret-manager rotate --key prod/db/password --strategy prompt
```

### Audit Logging

```bash
# View audit log
openclaw-secret-manager audit show

# Export audit log
openclaw-secret-manager audit export ./audit-$(date +%Y%m%d).log

# Clear audit log
openclaw-secret-manager audit clear
```

## Configuration

Edit `~/.config/openclaw-secret-manager/config.yaml`:

```yaml
default_backend: 1password

audit:
  enabled: true
  log_file: ~/.config/openclaw-secret-manager/audit.log

rotation:
  enabled: true
  default_policy: 90d
  notify_before: 7d

backends:
  1password:
    account: my.1password.com
    vault: Production
  bitwarden:
    server: https://vault.bitwarden.com
  local:
    storage_path: ~/.config/openclaw-secret-manager/secrets
```

## Security

- **No secrets in logs**: Secret values are never logged
- **Encrypted at rest**: Local backend uses age encryption
- **Audit trail**: All access is logged with timestamps
- **File permissions**: Config directories are 700, files are 600

## Audit Log Format

```
[2024-01-15T10:30:00Z] ACCESS  user=deciple1 backend=1password key=prod/db/password status=success
[2024-01-15T10:31:00Z] ROTATE  user=deciple1 backend=local key=api/stripe status=success strategy=generate
[2024-01-15T10:32:00Z] ACCESS  user=deciple1 backend=bitwarden key=prod/api/key status=failed not_found
```

## Integration with OpenClaw

Add to your skill's `SKILL.md`:

```yaml
metadata:
  openclaw:
    requires:
      skills:
        - openclaw-secret-manager
```

Use in your skill:
```bash
DB_PASS=$(openclaw-secret-manager get --backend 1password --key op://prod/db/password)
```

## License

MIT License - See LICENSE file

## Contributing

Pull requests welcome! Please ensure:
1. No secrets in code or tests
2. Audit logging for new operations
3. Updated documentation
