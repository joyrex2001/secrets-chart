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
