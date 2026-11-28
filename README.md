# Hermes desktop with extra CLIs

This extends `nousresearch/hermes-agent:latest-desktop` with Bitwarden (`bw`), Forgejo (`fj`), GitHub (`gh`), and Himalaya (`himalaya`). It leaves any CLI already on the upstream `PATH` untouched and keeps the upstream entrypoint and configuration.

GitHub Actions pulls the latest upstream desktop image daily at midnight UTC, builds for Linux AMD64, and tests all four CLIs before publishing to `ghcr.io/font44/hermes-image:latest`. You can also run the workflow manually from the Actions tab.

Build the Linux AMD64 image locally:

```sh
docker build --platform linux/amd64 --pull --no-cache -t hermes-desktop .
docker run --rm --network none --user hermes --env HOME=/tmp --entrypoint /bin/sh hermes-desktop -ec \
  'bw --version; fj version; gh --version; himalaya --version'
```

Each build uses the latest available versions: GitHub CLI and Himalaya from their signed APT repositories, Bitwarden CLI from npm, and Forgejo CLI from its latest Codeberg release.
