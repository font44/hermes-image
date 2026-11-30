# Hermes desktop with extra CLIs

This extends `nousresearch/hermes-agent:latest-desktop` with the following tools:

- Bitwarden (`bw`) from npm
- Forgejo (`fj`) from its latest Codeberg release
- GitHub (`gh`) from its signed APT repository
- Himalaya (`himalaya`) from its signed APT repository
- Neovim (`nvim`) from the base image’s APT repositories
- Faster Whisper CLI (`whisper-ctranslate2`) from PyPI
- yt-dlp (`yt-dlp`) from its latest GitHub release

The build fails before installing anything if any of these executables is already on the upstream `PATH`. The upstream entrypoint and configuration are unchanged.

Build the Linux AMD64 image locally:

```sh
docker build --platform linux/amd64 --pull --no-cache -t hermes-desktop .
docker run --rm --network none --user hermes --env HOME=/tmp --entrypoint /bin/sh hermes-desktop -ec '
  bw --version
  fj version
  gh --version
  himalaya --version
  nvim --version
  whisper-ctranslate2 --help
  yt-dlp --version
'
```
