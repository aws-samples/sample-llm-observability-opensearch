# Contributing to LLM Observability with OpenSearch

Thank you for your interest in contributing to this project. We welcome bug reports,
feature requests, and pull requests.

## Reporting bugs and requesting features

Before opening an issue, check whether a similar one already exists. When filing a bug,
include:

- Steps to reproduce (ideally a minimal script or `curl` command)
- Expected vs. actual behaviour
- Your OS, Docker version, and Python version
- Any relevant log output (`make logs`, `make logs-dataprepper`, `make logs-collector`)

> [!IMPORTANT]
> **Do not open a public GitHub issue for security vulnerabilities.** Report them
> through the [AWS vulnerability reporting page](http://aws.amazon.com/security/vulnerability-reporting/).

## Contributing via pull requests

1. Fork the repository and create a feature branch from `main`.
2. Make focused changes — one concern per PR.
3. Run the test suite locally before submitting:
   ```bash
   make up && make template && make test   # integration smoke test
   cd app && python -m pytest tests/ -v    # unit tests
   ```
4. Ensure no secrets or credentials are present (`*.env`, `*.key`, `*.pem` are
   blocked by `.gitignore` — do not bypass this).
5. Open a pull request against `main` with a clear description of what changed and why.

## Code of conduct

This project follows the
[Amazon Open Source Code of Conduct](https://aws.github.io/code-of-conduct/).

## Licensing

By contributing, you agree that your contributions are licensed under the
[MIT-0 License](LICENSE) that covers this project.
