# Rule: Security & Privacy Policy

- **Never** commit or store:
  - Apple ID passwords or authentication codes
  - API keys or access tokens
  - Private signing keys or provisioning secrets
  - Personal device UDIDs
  - Sensitive account identifiers
- Use environment variables or iOS Keychain for runtime secrets.
- Never expose Windows Apple device services (`27015`) to public network interfaces.
- Keep WSL2 `portproxy` and firewall rules restricted to the intended WSL interface only.
- Inspect `.gitignore` before committing new config/cache/signing files; preserve existing exclusions.
- Require explicit user confirmation for destructive remote PC actions (e.g., shutdown, restart, terminate process).
