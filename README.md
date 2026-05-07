# Secrets Chart

A Helm chart to create arbitrary Kubernetes secrets from a list of names and keys with configurable random values.

## Install from GitHub Pages

Add the Helm repository and install the chart:

```bash
# Add the Helm repo
helm repo add secrets-chart https://joyrex2001.github.io/secrets-chart
helm repo update

# Install the chart
helm install my-secrets secrets-chart/secrets-chart

# Or install a specific version
helm install my-secrets secrets-chart/secrets-chart --version 0.1.0
```

## Configuration

Configure secrets in `values.yaml` or via `--set`/`--values` flags:

```yaml
secrets:
  - name: my-secret
    type: Opaque  # Optional, defaults to Opaque
    keys:
      username:
        type: alpha      # alpha, alphaNum, numeric, or ascii
        length: 8        # Number of characters
      password:
        type: alphaNum
        length: 16
      static-key: static-value  # Or provide a static value
```

## Random Value Types

- `alpha`: Alphabetic characters only (a-z, A-Z)
- `alphaNum`: Alphanumeric characters (a-z, A-Z, 0-9)
- `numeric`: Numeric characters only (0-9)
- `ascii`: ASCII characters

## Usage

```bash
# Template the chart (local development)
helm template . --debug

# Install from local source
helm install my-secrets .

# Install from GitHub Pages with custom values
helm install my-secrets secrets-chart/secrets-chart --version 0.1.0 --values my-values.yaml

# Upgrade existing release
helm upgrade my-secrets secrets-chart/secrets-chart
```

Note: Random values are preserved across upgrades. If a secret key already exists in the cluster, its value won't be regenerated.

## CI/CD

The chart is automatically packaged and published to GitHub Pages when changes are pushed to `main` or a tag is created. See `.github/workflows/release.yaml` for details.
