# Hermes desktop with extra CLIs

This image extends the upstream Hermes desktop image with `bw`, `fj`, `gh`, `himalaya`, `nvim`, `whisper-ctranslate2`, and `yt-dlp` from Nix, plus `cua-driver` installed with `hermes pm`. Hermes is configured to use the baked-in driver even when `/opt/data` is mounted. The upstream entrypoint and user are unchanged.

Build on Linux AMD64 with Nix flakes and Docker BuildKit enabled:

```sh
./build-image.sh
```

CI uses the same command to build the image before publishing.

Update the Nixpkgs pin with `nix flake update --flake path:.`. The Hermes base image uses the upstream `latest-desktop` tag.
