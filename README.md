# Hermes desktop with extra CLIs

This image extends the upstream Hermes desktop image with `bw`, `fj`, `gh`, `himalaya`, `nvim`, `whisper-ctranslate2`, and `yt-dlp`. Nix builds the CLI layer; Docker adds it without changing Hermes' entrypoint, user, or environment.

Build on Linux AMD64 with Nix flakes and Docker BuildKit enabled:

```sh
./build-image.sh
```

CI uses the same command to build the image before publishing.

Update the Nixpkgs pin with `nix flake update --flake path:.` and the Hermes base digest in `Dockerfile`. Rebuild and review the pin changes together or separately; neither input updates automatically during a build.
