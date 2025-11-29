# Prowlarr Simple Alpine Image

This project aims to provide a lightweight [Prowlarr](https://github.com/Prowlarr/Prowlarr) image for containers. No complex systems, just an Alpine image with the latest release build from Prowlarr. All it needs is a volume for `/config`.

## Usage

Find the latest published tag in the [Packages](https://github.com/IKazumori/Prowlarr-Simple-Alpine-Image/pkgs/container/prowlarr) section.

```shell
podman run -v prowlarr-config:/config -p 9696:9696 ghcr.io/ikazumori/prowlarr:2.3.0.5236
```
