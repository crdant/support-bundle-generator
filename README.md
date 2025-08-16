# Support Bundle Generation Example

I recently talked with a Replicated customer who asked when we might offer the
ability to generate and upload a support bundle using the [Replicated
SDK](https://docs.replicated.com/vendor/replicated-sdk-overview). This comes
up occasionally since we introduce the SDK, including from the very first
software vendor who tried it.

We haven't added this feature, and don't plan to. It feels odd to say that.
Why wouldn't we add something that has been asked for since the earliest
pre-releases of the SDK. The reason we aren't going to do it is because
effectively collecting a support bundle in the cluster goes directly against
one of the core goals of the SDK---requiring mininmal privileges in the
cluster.

The other reason we don't plan to do it is that it's pretty simple to do
already if your customer trusts you with doing. This code is an example you
can use to consider how to implement this feature.

## ⚠️ Disclaimer

**This is not an official Replicated product.** This tool is provided "AS IS"
without any warranty or support from Replicated. While I work for Replicated
and am happy to help, we can't offer support through our usual channels and I
can't promise to meet any SLAs. Use at your own risk.

## ✨ Features

- Automated collection of cluster resources, configurations, and logs
- Built-in analysis of cluster health and component status
- Secure transmission of support bundles to Replicated
- Minimal RBAC permissions for secure operation
- Configurable resource requests and limits

## 🚀 Installation

### Prerequisites

- Kubernetes cluster (v1.21+)
- Helm v3+
- `kubectl` command-line tool
- Replicated license (if using with KOTS)

## ⚙️ Configuration

The following table lists the configurable parameters for the Support Bundle Generator chart:

| Parameter | Description | Default |
|-----------|-------------|---------|
| `supportBundle.image.registry` | Container registry for the support bundle image | `ghcr.io` |
| `supportBundle.image.repository` | Image repository | `crdant/replicated-toolkit` |
| `supportBundle.image.tag` | Image tag | `latest` |
| `supportBundle.image.pullPolicy` | Image pull policy | `IfNotPresent` |
| `supportBundle.resources` | Resource requests/limits for the job | `{}` |
| `serviceAccount.create` | Create service account | `true` |
| `serviceAccount.name` | Service account name | `""` (auto-generated) |
| `rbac.create` | Create RBAC resources | `true` |
| `imagePullSecrets` | Image pull secrets | `[]` |
| `nodeSelector` | Node selector for pods | `{}` |
| `tolerations` | Pod tolerations | `[]` |
| `affinity` | Pod affinity rules | `{}` |

## 🛠 Development

### Prerequisites

- Make
- Docker/`nerdctl`
- Helm
- Replicated CLI

### Building and Releasing

```bash
# Set up environment (optional)
echo "REPLICATED_APP=your-app-slug" > .env

# Lint the Helm chart
make lint

# Build and push container image
make image

# Create a new release in Replicated
make release
```

### Project Structure

```
.
├── charts/                  # Helm chart for the support bundle generator
│   └── support-bundle-generator/
├── replicated/              # Replicated KOTS manifests
│   ├── application.yaml     # Application definition
│   ├── lint-config.yaml     # Linting configuration
│   └── support-bundle-generator.yaml  # Helm chart reference
├── .envrc                   # direnv configuration
├── .gitignore               # Git ignore file
├── Makefile                 # Build automation
└── README.md                # This file
```

## 🔒 Security Considerations

The Support Bundle Generator requires cluster-wide read permissions to collect
diagnostic information. The RBAC configuration is designed to provide the
minimum necessary permissions for collection without any write access to your
cluster.

Review the `clusterrole.yaml` file to understand exactly what permissions are being granted.

## 📄 License

This project is available as open source under the terms of the Apache 2 License.

## 🙏 Acknowledgements

- Built with [Troubleshoot.sh](https://troubleshoot.sh/)
- Distributed with [Replicated](https://replicated.com/)

