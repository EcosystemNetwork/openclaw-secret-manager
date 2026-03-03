# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2024-03-03

### Added
- Initial release of OpenClaw Secret Manager
- Multi-backend support: 1Password, Bitwarden, and local age-encrypted storage
- Secret rotation automation with configurable strategies
- Comprehensive audit logging for all credential access
- CLI interface for get, set, rotate, list, and audit operations
- Configuration file support (~/.config/openclaw-secret-manager/config.yaml)
- CI/CD pipeline with GitHub Actions
- MIT License

### Security
- All secrets encrypted at rest (local backend uses age)
- No secrets logged to console or audit log
- Proper file permissions (700 for dirs, 600 for files)
- Audit trail for all operations with timestamps

## [Unreleased]

### Planned
- Vault/volume migration tools
- Secret backup and restore
- Integration with AWS Secrets Manager
- Integration with Azure Key Vault
- Integration with GCP Secret Manager
- Rotation scheduling with cron
- Notifications (email/Slack) before rotation
- Secret expiration warnings
