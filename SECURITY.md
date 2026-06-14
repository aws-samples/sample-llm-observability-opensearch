# Security Policy for LLM Observability with OpenSearch

If you discover a potential security issue in this project, **do not open a public
GitHub issue**. Please report it through the
[AWS vulnerability reporting page](http://aws.amazon.com/security/vulnerability-reporting/).

## Local development security posture

This sample runs OpenSearch with `DISABLE_SECURITY_PLUGIN=true` and binds all service
ports to `0.0.0.0`. This is intentional for local development — see the `[!CAUTION]`
block in the README for details. Never deploy this configuration to a host with a
public IP address without enabling the OpenSearch security plugin and adding firewall
rules.

## Secret handling

- Never commit `.env` or any file containing real API keys. The `.gitignore` blocks
  `.env`, `*.key`, `*.pem`, and `credentials.json`.
- Use `.env.example` as the only committed template — it contains placeholder values
  only.
