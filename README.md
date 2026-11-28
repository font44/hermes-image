# Hermes desktop with extra CLIs

This extends `nousresearch/hermes-agent:latest-desktop` with Bitwarden (`bw`), Forgejo (`fj`), GitHub (`gh`), and Himalaya (`himalaya`). It leaves any CLI already on the upstream `PATH` untouched and keeps the upstream entrypoint and configuration.

GitHub Actions rebuilds the Linux AMD64 image daily at 04:23 UTC, pulling the latest upstream desktop image on each build. It checks all four commands before publishing to `ghcr.io/<owner>/<repo>:latest`. You can also run **Build Hermes desktop image** manually from the Actions tab. If you want anonymous pulls, make the GHCR package public.

Build the Linux AMD64 image locally:

```sh
docker build --platform linux/amd64 --pull --no-cache -t hermes-desktop .
docker run --rm --network none --user hermes --env HOME=/tmp --entrypoint /bin/sh hermes-desktop -ec \
  'bw --version; fj version; gh --version; himalaya --version'
```

Each build uses the latest available versions: GitHub CLI and Himalaya from their signed APT repositories, Bitwarden CLI from npm, and Forgejo CLI from its latest Codeberg release.
